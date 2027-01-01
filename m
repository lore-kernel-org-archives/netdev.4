Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798779808;
	b=1TE0QVamBNlrHWFPTmEyBbCihLpBGrlfMlpODFlHufgduU9jPpcjSAvnTUVlvLsPKLJk
	 ZrNVyR1HDNQ7Sir0snMDf0q5tAPPt2Nu1aMHsJkrtx0yWHMSYH05QY5GmJ9Q/viZPhcZQ
	 DpwjWeHNcGpRGxl0tUwnt6/8HDdRnC51ZcbNtYNXBUwg2SxBi1bRAErR3StVTMCZU/+Hl
	 KRzEhTgsHpGzGJfRj0ks62V40IqSfzgwrvvY5aoYi4JbR4Vk8GmSeHxWQRklKMzQ80Qm7
	 pSGv+fsvM/WpcVsihrDo87xeEuN1HshpPlMCmQ818IF3iCXIY9RwyZsL7NDJjRyuitg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798779808;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=GT2fgxax1OKhS6jmtKGmnaOkpLusaUKqhlU+kcs8o3E=;
	b=28FwehQI6ecIkd0Qr8kS1T3v1w2RMw3xfxCNGHaTbYCNoTCyiCauaN0TWqVvDVtEQ3Y8
	 jxwRBRgFpCz/J+DESiamDXTjRP/m+LF29VqnqEZmjZDzTabSkePm2nbxszsyR3G6RULIt
	 M4UEG2grQI3UQaCenRtEbKJ9u1fhbXi0UpoAngZlJkzVDolK9BkKc05ZSdrAp11sSKtks
	 niBTV/y2v6S0wiY4OdbF0hhnySCSL/z+VVuX9I/ipzHy34UtdlB0RLyyS+m6e9GwCCPuP
	 3/zXFXqqIoJ4Ewcm5gYITeDCBkYiHuo/J3CZf2eSpl7EtEwmgw8lO0RvDuyhFZZ9zcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="l/GUt3bj";
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1829E606A31F
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 05:03:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1829E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l/GUt3bj
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1e1a25c75d3so2005244c88.1
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 21:03:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798779807; x=1799384607; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GT2fgxax1OKhS6jmtKGmnaOkpLusaUKqhlU+kcs8o3E=;
        b=l/GUt3bjMl+ZpSt89CYtkL04puuoKurRCNX7zsmc2FeksXg0+0Px6c7L2KJc1MxKNB
         thQ2sbQPnJ6HGwFfsK3tiIjCEz34Ghnn+mNEpjKXKs9sR+Ys2tUBKKJpm3EmbYMK9dTi
         akDyHoBpAq7Rr/mKSJ0QAh2bhGkiKiEcKDIdYCR77M2BAXdCLx/WT9qfQfHPE3eVX/4W
         thpQNloQuSMKq8isVnctrFtmG/d1k23fzt15OU2rovwBM8pUFLof47KKVyXLo1zdD4nk
         sHgeUdMRPu6IKVo7ZTQPbrl8+vP6ZQM0Zr/AXbxGDK59yO+TJa32nD1gMMtOTxvkDcf6
         mBog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798779807; x=1799384607;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GT2fgxax1OKhS6jmtKGmnaOkpLusaUKqhlU+kcs8o3E=;
        b=Edbpfr7efj7epQb5ttZX6pI4SE3CLdthEJFAUFbh9pNwOHN2MmRdHNiFhD8kQAOkpe
         zCVknnplNxa1lm9XSoD0cvZ2OweWb2stPzFidXgequrSVGsRzwRDQpdr5qnUh+4VkuXU
         Kixk46LX7qpcPDL2rVRIEZlGLw8Nn6Dvbd227spULnLtNXrwOWR0pxOQH31lVxB2LFpq
         WUJtpEDEMnGqKPsDfQgsZYYUPaUUQBuvdlDaWmWHoBABDEc1IhnB429yePjEBn/tZhzw
         K+Dke8EJletJnZJvRib5OZEG51hEL/9TamaH14J7gOKwE4juotbPgMJtsjdnccwaWE4g
         yXmQ==
X-Gm-Message-State: AB4q+uFg9EnmQ0zZzUIO+dtkyVeDPv4nJJUTA/ReKixstZFJZaHHpE89
	UYiXor40VDVA4isq5O21EZ0gZBpoGdPFejwjYC4zYNXODjMqssKr8bZmJXPSnRI7jpw=
X-Gm-Gg: AZFdTZetjGWxaZQGnxSCOw/GdErnnGY2jXjrv78TU4w9a33rrXsXHm/VURmD1tQEYq1
	1HUFphIVECbT7HZoKqgIq7TDtP0XrfmmPNTCb84dWab8FN8JK9gxMogW2aC5TS5ql0xZp8xAt09
	tHXB4sOkRETbNKZGWocHPV+z8YScqT4bF0E6CpJhcHBBmVDyIkEeQDRfP43+bujw1Lg/mTl6lgW
	P/WOTeiQcKgSIQhCNTdqTTsG/8kHRbGS02KcukfewfTjZp7E06PVvwelKejCrgVyjrOvT+vP+NG
	Sn3Ks9hkQcVQUSAgO/fZnldIcmMwoaLXj4elY4Zsl75EX27CHoAgFGOmL+vtQWgCfCZGnflRmic
	y36ZzEEeone8tBLjYvwWuF9QySEE7naVryVS+rJ88AmbPLVbvBX/VZpurlwLtGlkZmxUUF75xxx
	+teI93QKyW9gbnPJ5E5OiiCwnmKUVkVL694U94UMeXMpTUxbtdVM2GAJl2dR1SM/L7fMvyxqTZ5
	6KwroqMrGCahXYv8AKYoRI0lFS3YciRpYbyRB8txLuiiqetOxDt9kqs4rNZT/Miak3FbDRxdifJ
	aIg5z5h630HFL6XaAYpLTfYX4glrKaV8oJ18vuBex8AaTYThy7wFnZZYaTQqJlyyQsJ6/Nle148
	tqXLW
X-Received: by 2002:a05:701a:cbdd:20b0:1b7:7637:2511 with SMTP id a92af1059eb24-1c9b731b75cmr29240266c88.13.1798779806964;
        Thu, 31 Dec 2026 21:03:26 -0800 (PST)
Received: from ubuntu-a.localdomain ([39.118.158.168])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm111911043c88.14.2026.12.31.21.03.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 21:03:26 -0800 (PST)
From: Kiwon Lee <kwl3434@gmail.com>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org,
	idosch@nvidia.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	kuniyu@google.com,
	kyuwoncho18@gmail.com,
	Kiwon Lee <kwl3434@gmail.com>
Subject: [PATCH net] ipv6: anycast: insert and delete the anycast route under idev->lock
Date: Fri,  1 Jan 2027 14:03:11 +0900
Message-ID: <20270101050311.310083-1-kwl3434@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Commit b5275fd42e75 ("ipv6: anycast: delete the anycast route under
idev->lock") moved ip6_del_rt() inside idev->lock in __ipv6_dev_ac_dec(),
but __ipv6_dev_ac_inc() still calls ip6_ins_rt() after dropping
idev->lock, and ipv6_ac_destroy_dev() still calls ip6_del_rt() after
dropping idev->lock.

Because IPV6_JOIN_ANYCAST no longer holds RTNL, a concurrent
addrconf_ifdown(dev, true) (for example via NETDEV_CHANGEMTU lowering the
MTU below IPV6_MIN_MTU, where dev remains registered) can slip between
write_unlock_bh(&idev->lock) and ip6_ins_rt() in __ipv6_dev_ac_inc():

  CPU0 __ipv6_dev_ac_inc           CPU1 addrconf_ifdown (NETDEV_CHANGEMTU)
  ------------------------------   ---------------------------------------
  write_lock_bh(&idev->lock)
    add aca to idev->ac_list
    ipv6_add_acaddr_hash(net, aca)
  write_unlock_bh(&idev->lock)
                                   rt6_disable_ip() (f6i not in FIB6 yet)
                                   idev->dead = 1; dev->ip6_ptr = NULL
                                   ipv6_ac_destroy_dev():
                                     unlink aca from idev->ac_list
                                     ip6_del_rt() -> -ENOENT (no-op)
  ip6_ins_rt(net, f6i)
    dev still registered -> f6i
    inserted into RT6_TABLE_LOCAL!
  aca_put(aca) -> kfree(aca)

The same race also applies against a concurrent __ipv6_dev_ac_dec():
ip6_del_rt() runs before ip6_ins_rt() and returns -ENOENT, leaving an
orphaned RTN_ANYCAST route in RT6_TABLE_LOCAL with no matching ifacaddr6
entry.

Move ip6_ins_rt() in __ipv6_dev_ac_inc() and ip6_del_rt() in
ipv6_ac_destroy_dev() inside write_lock_bh(&idev->lock), matching
__ipv6_dev_ac_dec(). This preserves the existing idev->lock -> tb6_lock
lock hierarchy and atomic context (ip6_ins_rt() runs under tb6_lock with
GFP_ATOMIC).

Discovery and runtime verification:
This issue was discovered via LLM-assisted code audit followed by manual
inspection of locking and route lifecycle in net/ipv6/anycast.c. It was
triggered and verified at runtime in a local QEMU (virtme-ng) VM running
mainline (CONFIG_IPV6=y, CONFIG_VETH=y, CONFIG_KASAN=y) by racing
IPV6_JOIN_ANYCAST against SIOCSIFMTU(1000) on a veth interface
(reproduced 4/4 runs, both as root and as unprivileged nobody inside
"unshare -Urn").

Observed symptoms on the unpatched kernel (after closing the socket and
waiting 2s with veth0 at MTU 1000):
  - /proc/net/anycast6 had no entry for veth0.
  - RTM_GETROUTE (RT_TABLE_LOCAL) and /proc/net/ipv6_route still showed
    the orphaned RTN_ANYCAST route (flags 0x00300001):
  fd00beef000000000000000000000151 80 ... 00000002 00000000 00300001 veth0
  - The stale route persisted even after restoring veth0's MTU to 1500.
  - No KASAN/BUG/WARNING stack trace occurred, as this leaves an orphaned
    FIB6 route rather than causing a UAF.

On the patched kernel tested under CONFIG_PROVE_LOCKING=y,
CONFIG_DEBUG_ATOMIC_SLEEP=y, and CONFIG_KASAN=y, 0 orphaned routes
occurred across 6,000 race iterations (3,000 root + 3,000 unprivileged
"unshare -Urn"), normal join/leave regression tests passed (100/100), and
no lockdep or KASAN warnings were observed.

Fixes: eb1ac9ff6c4a ("ipv6: anycast: Don't hold RTNL for IPV6_JOIN_ANYCAST.")
Signed-off-by: Kiwon Lee <kwl3434@gmail.com>
---
 net/ipv6/anycast.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/net/ipv6/anycast.c b/net/ipv6/anycast.c
index d66d0154ac..d1cd3a91fe 100644
--- a/net/ipv6/anycast.c
+++ b/net/ipv6/anycast.c
@@ -372,11 +372,10 @@ int __ipv6_dev_ac_inc(struct inet6_dev *idev, const struct in6_addr *addr)
 	rcu_assign_pointer(idev->ac_list, aca);
 
 	ipv6_add_acaddr_hash(net, aca);
+	ip6_ins_rt(net, f6i);
 
 	write_unlock_bh(&idev->lock);
 
-	ip6_ins_rt(net, f6i);
-
 	addrconf_join_solict(idev->dev, &aca->aca_addr);
 
 	inet6_ifacaddr_notify(idev->dev, aca, RTM_NEWANYCAST);
@@ -447,14 +446,13 @@ void ipv6_ac_destroy_dev(struct inet6_dev *idev)
 	write_lock_bh(&idev->lock);
 	while ((aca = ac_dereference(idev->ac_list, idev)) != NULL) {
 		rcu_assign_pointer(idev->ac_list, aca->aca_next);
+		ip6_del_rt(dev_net(idev->dev), aca->aca_rt, false);
 		write_unlock_bh(&idev->lock);
 
 		ipv6_del_acaddr_hash(aca);
 
 		addrconf_leave_solict(idev, &aca->aca_addr);
 
-		ip6_del_rt(dev_net(idev->dev), aca->aca_rt, false);
-
 		aca_put(aca);
 
 		write_lock_bh(&idev->lock);
-- 
2.43.0

