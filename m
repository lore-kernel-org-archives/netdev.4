Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798329283;
	b=GOKV19F8wJgF68wI0pBNwLQkUMTtOpbFJeJaQZxZoGygGibiQageeOxnpbXAqgmQlhiF
	 CF2MByUAuKCWhFtoXfLqawV/YTgWJnTAFt7HSQDD6vJonAl9H5z4YdDzgbA52sJ8xKWP7
	 T2h2voO46UsSe67aAHdO9L746LAxT9dxB1/E0h0WBlviJgtYOHDRtA9D5MwojZc06eNc1
	 APxsIW2/UrXCpbMS6E412gDkLeoSRNNDC1V6U9EdE5JjSTWQKHVGplqsVzf2HnHDV0EGY
	 AFUPX2S6CJeWE+/JZqu6ANeQeOaxNZa3YLya7C+vZnn6DAgIqFOqeyJUc32WCdF7Y0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798329283;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=asDrIHb9oOJU15DNWz+bIhmHkn30DlcwONbdLicjbQE=;
	b=kQwDLuyDlAVaWEnWzsKS5UuW/dUzCbORbdbNI5m6P7D53nfIYSXOAUuFPnVjvhMuXOJn
	 JZRfg3FM3j7JqJntj3L9YpGoZJEqLnXN6Kz/nl8lwAtOaKAjrpjaZJSIlGK3T/fJ7QDTw
	 CB44Npw1K5AJHiUesY05cI23g0mXKQgV0/MOTFQtfgrnbGUPCk/lsdclDAtiY74w5CGi3
	 CQ3IcpJBCVS5foFATMKX0J6p4cNT+W6YJvhUeWtUT1y2b5Ok8JUn1cWWdCqJu2jOuOM5j
	 VEOU/ep5Ed4On1066JjPUZ5jvoffIQmCSKhQhqyyazU4a6oOvWNaukecR6PWsVuhurQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="zACzR/5l";
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E0F8606A31F
	for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 23:54:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E0F8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zACzR/5l
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-3282db206d3so6056530eec.0
        for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 15:54:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798329282; x=1798934082; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=asDrIHb9oOJU15DNWz+bIhmHkn30DlcwONbdLicjbQE=;
        b=zACzR/5lCp2Qks4uDv3VVIQb3BKmczRBb+ITUwXUM0v75FnFvGwjqsbUmSgf/uYyiF
         y/zOhKN275VSltAbCBZ9qSSDJAyyKoWciwys2Euh6FzbgWVBefjbCUM15TQTsdcD1HNu
         T3fJwo7hVlHYSwRRur77ClR5YPDog+UZFoqOAq4YgTUrJkBo93n/Lxd8juwmiFLuPa8S
         9fMBSm3e/2XVGVykkCG+BFGuu3tidfCDjsvTxH+2nduyktnCI5ZHp6ELrhC84jTF7jt7
         lH5TBm2NwRbhFsJcE3tzlMRQiuYM0HrthE2AjLAZ5Zzj8Q/+pDBFFx/GVH1mW99tiwDX
         NCZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798329282; x=1798934082;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=asDrIHb9oOJU15DNWz+bIhmHkn30DlcwONbdLicjbQE=;
        b=WmtzKlorWh4wGrlnlST2eMroQ9AhfmysReaO6o05dzT4Oj3gj9dA4ynontde3Ub6o2
         s3jBMztb2sxofpTYHyY/U1DsmA4i/M+h5/7Ii2dCN0GBCor47TTx3lIDykeft2hASeJ5
         bHMd2gwoCCR0nwFsVwu2EmMJjhH3TaKTPDe2cutnl/JfwgbcNHMrpEOAY6S/42GPjlMI
         oJ6rJBmu5p+GNYcgnKW7LNkkrnMdCr8LJJ4/QoxTTFGCB/SopSFeeD1HJv3IVxjLlc8w
         Tvj4ZN6yIkhOxYuZYv0icHzFMQD9WXXZGRtC2hVucOi7ZBqrx5K68Oe7EEifTGbfzoSv
         nsFw==
X-Forwarded-Encrypted: i=1; AL+hErGlb2h0Q3/TcFCjIeWgh6L7JcPIKhfDO5wWvVW1B6fW2b3had+/+JkqN+/vt84MPqNL619IC3g=@vger.kernel.org
X-Gm-Message-State: AB4q+uE60SdlCNHfkrbpjXJQBNR940SIxKaMKFX8MUnp8L1aj76PbpLN
	CNnMuaaNnn9wy/9S4VnEQnRr3iWFkZevgeaqWk0ruDybaVwLTFXb1B7B
X-Gm-Gg: AZFdTZePG9UCS8xQBwtQZkYu8K+eO82nxAJ9Yy37D+eJYZ+8eO96IO9yZDE5sS3oql5
	09hsQr7jrjPywGojnjiIbMnayneZig8tDN/ViwPi+KGb40WPJlWd/fDYHAN7hgrIU+t2MRhDGSU
	EXJVGWd+dPzHOlOx/OS1DAlSe2Q/FNfeEOrbweczK/hTtyZd1opwAjdz7N6w8nlIXi6SP1Bfeu5
	3kSJMW5IUXih5btsofVnqcEoS2s8vKoKyCH0o0Cx/MfowYnS3ioYfWmwhW4zdJHcAqHAa6PlS5J
	Box1EZ3NBSqbLH4rQtVApgQx/SisNxrKgAptRXk4LyEY4ofUTZxgmfrvE/oS6+G3LQULWA+IXdf
	q6RnTIir8jQq50N5hjkGpI9C5+rpINgBCKTQk6kITHO22Cx8bM0wbZjnvV3d1Au0iqulQw4GRls
	L2nodkPFJ3U8HiYl3o2sPGu5FTA7gkUCUEFDUdt+tys8OjjxfHTZ030n1Cgc1Ourdp8O2LEKy09
	U3l4VVeUgqVoE6i+rVHzQZdhAMdocmYjfFDnuQq5pzerjloZovN7bwqnNGUsoGZK/SA78l7K8hc
	sOPlFdKjyWpgJRzy67MgUBIqplhiCuIW0xqFMX5MwO/czLQ3/mi/qnOvNvLf8xUiUYqA0jGr7MQ
	/ouoprMLqNvlWQiNcsaz4gHrrO3Km0js1tMWHgtJKKBmV+OG9WdIAc768HXKeXsCFMXtVgFMGBi
	mA0w==
X-Received: by 2002:a05:7300:fb85:b0:38a:c08d:78ea with SMTP id 5a478bee46e88-38b27b00436mr24219665eec.32.1798329282221;
        Sat, 26 Dec 2026 15:54:42 -0800 (PST)
Received: from server1868-4.tail96fc24.ts.net ([199.188.91.198])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d10adacf8sm34998767eec.8.2026.12.26.15.54.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 15:54:41 -0800 (PST)
From: Austin Schuh <austin.linux@gmail.com>
To: Xin Long <lucien.xin@gmail.com>,
	Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>
Cc: linux-sctp@vger.kernel.org,
	netdev@vger.kernel.org,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	linux-kernel@vger.kernel.org,
	Austin Schuh <austin.linux@gmail.com>
Subject: [PATCH net] sctp: take the RCU read lock in sctp_bind_addr_state()
Date: Sat, 26 Dec 2026 15:54:38 -0800
Message-ID: <20261226235438.466890-1-austin.linux@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

With CONFIG_PROVE_RCU_LIST, an ABORT that arrives while the application
is using the socket can trigger this warning:

  WARNING: suspicious RCU usage
  net/sctp/bind_addr.c:419 RCU-list traversed in non-reader section!!
  1 lock held:
   #0: (sk_lock-AF_INET){+.+.}-{0:0}, at: sctp_setsockopt
  Call Trace:
   sctp_bind_addr_state
   sctp_sf_do_9_1_abort
   sctp_do_sm
   sctp_assoc_bh_rcv
   sctp_backlog_rcv
   __release_sock
   release_sock
   sctp_setsockopt

sctp_bind_addr_state() used to take the RCU read lock itself.  That was
removed because its callers were thought to always hold it, as the
packet receive path does.  But if the application owns the socket when a
packet arrives, the packet goes on the socket backlog.  release_sock()
processes it later, without the RCU read lock.

We found no way for this to cause more than the warning.  The backlog
runs with the socket lock held, and addresses are only removed from an
association's list under that lock.

Take the RCU read lock in sctp_bind_addr_state() again, as
sctp_bind_addr_match() and sctp_bind_addr_conflict() do.

Found by the tests of our userspace SCTP message bridge application, on
a kernel with lockdep.  A small program that aborts associations while
other threads call setsockopt() on them triggers the warning on net/main
in every 20-second run, and in none with this patch.

Fixes: 3cab2afb149c ("sctp: remove rcu_read_lock from sctp_bind_addr_state")
Signed-off-by: Austin Schuh <austin.linux@gmail.com>
---
The fix and this message were written by an LLM coding agent (Claude)
working with me.  I reviewed them before posting.

Tested on net/main in a virtme-ng VM with KASAN, lockdep and kmemleak:
the reproducer above, sctp_ifwdtsn.sh, sctp_vrf.sh, lksctp-tools
func_tests (v4 and v6) and the bridge's own tests pass without reports.

 net/sctp/bind_addr.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/net/sctp/bind_addr.c b/net/sctp/bind_addr.c
index 31737f144c7f..0b20dac2df1e 100644
--- a/net/sctp/bind_addr.c
+++ b/net/sctp/bind_addr.c
@@ -411,19 +411,24 @@ int sctp_bind_addr_state(const struct sctp_bind_addr *bp,
 {
 	struct sctp_sockaddr_entry *laddr;
 	struct sctp_af *af;
+	int state = -1;
 
 	af = sctp_get_af_specific(addr->sa.sa_family);
 	if (unlikely(!af))
-		return -1;
+		return state;
 
+	rcu_read_lock();
 	list_for_each_entry_rcu(laddr, &bp->address_list, list) {
 		if (!laddr->valid)
 			continue;
-		if (af->cmp_addr(&laddr->a, addr))
-			return laddr->state;
+		if (af->cmp_addr(&laddr->a, addr)) {
+			state = laddr->state;
+			break;
+		}
 	}
+	rcu_read_unlock();
 
-	return -1;
+	return state;
 }
 
 /* Find the first address in the bind address list that is not present in

base-commit: d1073e098336e9e00a8621ca7b39ea029e87bc31
-- 
2.47.3

