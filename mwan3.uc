let ub = ubus.call("mwan3", "status", {});
if (!ub)
    return false;

/* Interfaces */
let ifaces = keys(ub.interfaces);

for (let iface in ifaces) {
    let info = ub.interfaces[iface];

    /* online */
    let online = (info.status == "online") ? 1 : 0;
    gauge("mwan3_interface_online")( { iface: iface }, online );

    /* uptime */
    gauge("mwan3_interface_uptime")( { iface: iface }, info.uptime );

    /* score */
    gauge("mwan3_interface_score")( { iface: iface }, info.score );

    /* lost */
    gauge("mwan3_interface_lost")( { iface: iface }, info.lost );

    /* track_ip */
    for (let t in info.track_ip) {

        /* status numeric */
        let st = 0;
        if (t.status == "up") st = 1;
        else if (t.status == "skipped") st = 2;

        gauge("mwan3_track_ip_status")(
            { iface: iface, ip: t.ip }, st
        );

        gauge("mwan3_track_ip_latency")(
            { iface: iface, ip: t.ip }, t.latency
        );

        gauge("mwan3_track_ip_packetloss")(
            { iface: iface, ip: t.ip }, t.packetloss
        );
    }
}

/* Policies */
if (ub.policies && ub.policies.ipv4) {
    let policies = keys(ub.policies.ipv4);

    for (let p in policies) {
        let members = ub.policies.ipv4[p];

        for (let m in members) {
            gauge("mwan3_policy_percent")(
                { policy: p, iface: m.interface }, m.percent
            );
        }
    }
}

return true;
