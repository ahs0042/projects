# suspicious_dns.zeek - simple example
redef Notice::policy += {
  [Notice::Info] = Notice::Action(Notice::ACTION_LOG)
};

export {
  redef enum Notice::Type += { Suspicious_DNS_Query };
}

const suspicious_suffixes: set[string] = {
  ".onion", ".examplebad", ".maltest"
};

event dns_request(c: connection, msg: dns_msg, query: string)
  {
    for (suffix in suspicious_suffixes)
      if ( query ends_with suffix )
        {
          NOTICE([$note=Suspicious_DNS_Query,
                  $msg=fmt("Suspicious DNS query %s from %s", query, c$id$orig_h),
                  $conn=c]);
        }
  }
