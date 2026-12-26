Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798288091;
	b=RHuvVxyTIjYuG920qZYSXAckYEA0q8jH71J5J1Xk3u/jcNCwCs5uyI1aKCTYVKwhfa8q
	 /dZ/bPX2jOJ1XqFHmrfpSWtN1TrkW3KlCwGSdOOn/8lnoVAaHuzwreuvqz3SBe45udzae
	 EG6ZBc+CwvEqir2zGZMAy1H2VxGLXrVMQwKD2TvUnOfRSq7YmdciYoPmkT2/hLwq2JbA4
	 a3GTNuICsh1mLzCvSfnvpaA8ayHLuQ0R/W8rC4PxRSN+q9egnrISntsmd8bw+xwC1Ah18
	 Xy3mQEWfl6z6xSiL5J5LWsSCJqiSCTkh6WASkkhdu48lzLFR5gnUESQgTsbXYS2EmLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798288091;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=CS3axZzdSxtl7/T0Hn+QJoB5voDKc0oHafkusq2xhq4=;
	b=MI0cnHv3NmNlCrPDzR/0XxAaXISDfOx2UVpgMd7/ElNCem99lgq4qCE4QI0Uyw6e7YJo
	 J79b1OrYQrFyBJDnhMWJ5MQPPBjE54hnBWiGbFgkTBmLAs9r6qNMXLUbVs6Y/lRSWpYAE
	 eSU62iUQMXVmkF8FWvBrBVdZ6vY3rg0li+SW9L9kCK7V+YDIqzqy4mxdiQzH2LhSgrNdu
	 IKvk6c1GUI4of3kyyUWhF4qB0g5BWIz84z3YOEwUIq42oM0PcOf+ZKfZqCHnII/DrIzhj
	 3xC/8v0aziLB0jWU+9pVMOveypIcejMjxmnHsvpyF27EibKx07x8N57DxPZ1BiuOUQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DVpdXlkU;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03293606A31A
	for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 12:28:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03293606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DVpdXlkU
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1bbf8d5afe9so2378219c88.0
        for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 04:28:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798288090; x=1798892890; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CS3axZzdSxtl7/T0Hn+QJoB5voDKc0oHafkusq2xhq4=;
        b=DVpdXlkUpsy6xATzv18RTnW1oPCZ5wMEqAx7cUQDG9m5ZLzeylymqg6WTBzK+Qjp4+
         TWap3chdzMqaWYZbJrImHA0KBlh42cQKNey0VvzpHqiWPzCghwvJAvwcNz5I2xG32g9S
         YqYOZapImRucvcVgS4l9RTxA0Jp0txpiuaa+SRC3YJ2Iw4Jl/EMfsNVyZPFTlQwb7f4P
         tLWDiztOzPKKQltREANJqhVhSmfGyiFS4tUR62izNT+EC5Ri9U5reXB2M5ep87WCywjc
         IvmxAOZ8rqLvYGYu6aldBaPTy3efhjJQfOfZPJVyCfZFq0p+8CWZMfbRwzQveqL0xAKJ
         Qf9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798288090; x=1798892890;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CS3axZzdSxtl7/T0Hn+QJoB5voDKc0oHafkusq2xhq4=;
        b=WyEWBE6rwhMZue7UIs7L5jBUswoxTN0b7qm9bCIDwDQqjmUWb+/xClx8wCXt/E22IG
         kOrDia/DKiUM/o9cGrNUFzOKcPx28ye07Iw3BrSfmY5HZ34aKKpu5R2xsvo9VCH8h8j0
         SALRsXbDxoagXWp0fIanrzs8R/L4sk29gxnDU216BK5aug6D760uYrbq0Rr/pxDBgXqw
         O8KjAdmhGrizPmrp9WHSdBYYUirtL08q/1p31sn++AVlnLfVB4MljnUJImaO67oq9X5v
         v15llaum7YuixJ4x4BL3/hWOglDAYqptFU4Q66vMVTz5oqd50CsPUaVTA+QpPKWtaWzA
         ziGg==
X-Gm-Message-State: AB4q+uGaignKWmqD59DFlSYHyxB2ofhGLkgP09mnkhmE3nkponG/4QUI
	0KK3jp0RfrA8hu7m1jKZ/b/1vi9kRguqlrmoq3mpC+KAj3KsMzyCE38z
X-Gm-Gg: AZFdTZfTHjoSWay2ea85oIlM9harqXKhTWSAjTDgLkvxP4XUuVTe42jJoFrrEvvizxj
	r2monYY3ZxwTsmQMydoAZYQp6UhpTAVIHc7a3j9yMzWELchKTxARC3e07nOAVoM3uX0MaiDVClh
	NhNOemOVd0Pu1v5/lfMcj9A2U8jm4pBDCtxvWbifc7WVWC0DpPA99JIE/CCMiBPJT7MXZaS+P1X
	lLPInBitbq7hg+DvpOcZmwXizYQkDQ2yiivX9kWKY7JBWtOlineNyKFUnAd5tyRQcpniwTw8MKP
	K3P54e/6Hiw3FQgSaRc/zfZyrIs7KTf/SK0u0h6hqcza13PW/3qyal6haqr5a/bcZsGJh37R/hu
	ee7jFFPp9qMBD1ITQQXDtRD43lp1b2ZhriB5Sh5wnkrxv9Z5Up3RBIns0XQ/iuq+ychDGtIryoN
	fVXy+6eyhm6/QnRefUFpdmzh1fWBg06SWLggSEZ7Qgj23r1m0/VfhB4tGv1zwOYM/bQPj3woNcT
	+0/Nj6UOE/PBWnnfDi2RTEcypKbCDN1OkfGUgctBiTuzICEJ/qewKw9XznoPB9MBwIeg1yNIhhj
	m2t/wah/mQ+n/f8C/TAW0Oj762Xxp2HgHBDJ2W6mx2cg1PPA5a47p59LUdQI7E+9k5m6kIkMv7O
	cxsHCotEwoEtD1SD9x0Ho3Eg=
X-Received: by 2002:a05:7300:80d6:b0:389:cbf4:eb31 with SMTP id 5a478bee46e88-38b18345007mr19560323eec.8.1798288089863;
        Sat, 26 Dec 2026 04:28:09 -0800 (PST)
Received: from Terra.tail0ac356.ts.net ([198.176.50.208])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d267a474csm21593197eec.22.2026.12.26.04.28.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 04:28:09 -0800 (PST)
From: Weiming Shi <bestswngs@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	Xiang Mei <xmei5@asu.edu>,
	Weiming Shi <bestswngs@gmail.com>,
	stable@vger.kernel.org,
	co+48333d2905a05204@bugs.sh
Subject: [PATCH net] vlan: require skb->data at mac_header in __vlan_insert_inner_tag()
Date: Sat, 26 Dec 2026 03:40:40 -0800
Message-ID: <20261226114037.492521-4-bestswngs@gmail.com>
X-Mailer: git-send-email 2.56.1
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

__vlan_insert_inner_tag() checks headroom and shifts mac_len - ETH_TLEN
bytes relative to skb->data, but subtracts VLAN_HLEN from a set
skb->mac_header without requiring skb->data == skb_mac_header(skb). When
br_vlan's __allowed_ingress() VLAN protocol-mismatch path pushes a fixed
ETH_HLEN on an skb with mac_len > ETH_HLEN (e.g. after a
VLAN_FLAG_REORDER_HDR=0 receive and act_mirred ingress redirect),
skb->data stays past skb_mac_header(skb): shifting from skb->data
corrupts the MAC header, and if skb->mac_header < VLAN_HLEN while
headroom before skb->data is at least VLAN_HLEN, the 16-bit offset wraps
to 0xFFFC..0xFFFF (hitting the ~0U unset sentinel at 3) and eth_hdr(skb)
reads ~64 KiB past skb->head:

  BUG: KASAN: slab-use-after-free in fdb_find_rcu (net/bridge/br_fdb.c:214)
  Read of size 6 at addr ffff8881040089c4 by task selftest_vlan/130
  Call Trace:
   <IRQ>
   dump_stack_lvl (lib/dump_stack.c:94 lib/dump_stack.c:120)
   print_report (mm/kasan/report.c:378 mm/kasan/report.c:482)
   kasan_report (mm/kasan/report.c:595)
   kasan_check_range (mm/kasan/generic.c:186 mm/kasan/generic.c:200)
   __asan_memcpy (mm/kasan/shadow.c:105)
   fdb_find_rcu (net/bridge/br_fdb.c:214)
   br_fdb_update (net/bridge/br_fdb.c:1077)
   br_handle_frame_finish (net/bridge/br_input.c:146)
   br_handle_frame (net/bridge/br_input.c:320 net/bridge/br_input.c:461)
   __netif_receive_skb_core.constprop.0 (net/core/dev.c:6335)
   __netif_receive_skb_one_core (net/core/dev.c:6454)
   netif_receive_skb (net/core/dev.c:6569 net/core/dev.c:6655 net/core/dev.c:6714)
   tcf_mirred_to_dev (net/sched/act_mirred.c:248 net/sched/act_mirred.c:328)
   tcf_mirred_act (net/sched/act_mirred.c:489)
   tcf_action_exec (include/net/tc_wrapper.h:59 net/sched/act_api.c:1175)
   tcf_classify (include/net/tc_wrapper.h:178 net/sched/cls_api.c:1779)
   tc_run (net/core/dev.c:4636)
   __netif_receive_skb_core.constprop.0 (net/core/dev.c:4711 net/core/dev.c:6299)
   __netif_receive_skb_one_core (net/core/dev.c:6454)
   netif_receive_skb (net/core/dev.c:6569 net/core/dev.c:6655 net/core/dev.c:6714)
   br_pass_frame_up (net/bridge/br_input.c:30 include/linux/netfilter.h:325 net/bridge/br_input.c:70)
   br_handle_frame_finish (net/bridge/br_input.c:237)
   ...
   process_backlog (net/core/dev.c:6569 net/core/dev.c:6920)
   __napi_poll (net/core/dev.c:8021)
   net_rx_action (net/core/dev.c:8084 net/core/dev.c:8241)
   handle_softirqs (kernel/softirq.c:669)
   do_softirq.part.0 (kernel/softirq.c:569)
   </IRQ>
   <TASK>
   __local_bh_enable_ip (arch/x86/include/asm/paravirt.h:506 kernel/softirq.c:473)
   __dev_queue_xmit (include/linux/bottom_half.h:33 include/linux/rcupdate.h:923 net/core/dev.c:5138)
   packet_sendmsg (net/packet/af_packet.c:3176 net/packet/af_packet.c:3208)
   __sys_sendto (net/socket.c:798 net/socket.c:816 net/socket.c:2281)
   __x64_sys_sendto (net/socket.c:2288 net/socket.c:2284)
   do_syscall_64 (arch/x86/entry/syscall_64.c:61 arch/x86/entry/syscall_64.c:89)
   entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
   </TASK>

Return -EINVAL when skb_mac_header_was_set(skb) and
skb_mac_header(skb) != skb->data, preserving unset-mac_header TX callers
(broader mac_len normalization across act_mirred and bridge ingress is
left to separate changes). Prepared with AI coding assistant support,
reproduced on an unmodified kernel in QEMU, and verified with KASAN.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Reported-by: <co+48333d2905a05204@bugs.sh>
Signed-off-by: Weiming Shi <bestswngs@gmail.com>（
---
 include/linux/if_vlan.h | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/include/linux/if_vlan.h b/include/linux/if_vlan.h
index c0cfb87d6682..5433c151ca13 100644
--- a/include/linux/if_vlan.h
+++ b/include/linux/if_vlan.h
@@ -367,6 +367,10 @@ static inline int __vlan_insert_inner_tag(struct sk_buff *skb,
 	const u8 meta_len = mac_len > ETH_TLEN ? skb_metadata_len(skb) : 0;
 	struct vlan_ethhdr *veth;
 
+	if (unlikely(skb_mac_header_was_set(skb) &&
+		     skb_mac_header(skb) != skb->data))
+		return -EINVAL;
+
 	if (unlikely(!pskb_may_pull(skb, mac_len)))
 		return -EINVAL;
 

base-commit: a970e67a3d506df5cde346100bfa6a81ff32ca72
-- 
2.56.1

