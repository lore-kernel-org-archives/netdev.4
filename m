Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797892985;
	b=Xzr8UWxY962eSepmi4D2ge57tTAelJxUY/uH4o8EjjiKelcTfu3V6YEaPWSadA1Wc2/Q
	 /gfydX0JG7lA3M5QzcpdnVsMAYaSNj6Y1O7bfjeMPd1brBS6OoaOl7Sccnv2cvqWdBaKg
	 MnHuOG6rNEa9S0Z7mDd/7Mwzx7XF/+btQYswc9Hct3XFw2/nAq7Uh0//xHQZe6mKbosHl
	 3Qnk9ANbdt0o/UrezY4KpvDaLydkNTPgmhETM1NiLKepsL+GF+BUiTlAGwnKQPkIQ+RIl
	 DJ4JmFJpoSizybE+i+IWKpEuposRdqrnclBIpSUYUcqNoHPIYwbCmjiWTdBo3HpvfDQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797892985;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=TSkc4B/I27tD1kPYmui2V5PR4TObfRHaT5IRUltY4ak=;
	b=KaQBiF7gNzLb5hJgLtzMpXAUPhHZkOO7mmSlMjO6+oVMWK9fzprAtMLVAEJlo/enRLYd
	 Epl/fKeuYc/nVjucgRdP80yGujHd/GNZZzHUwpvCQ/KmflnSZKCiVRDlSJJt5doxAaeuY
	 blSfeS3ofjor9cfLRP5Eu9pvwI5ma73KQLgl88PezJN4ap3NONRSpeX17/++klWIneFOD
	 vI79pxYuU1LbzzrQ/Fj9oe7YMSNYpMd9GQMw1UJgvgAe3j6HvsTjb3REQjkZoy1NcDkfn
	 saiPhbDZ/XaXxijd19pHrprcJSoZKuLn+WNqZH3KToT2pId0yxt6Dl7HAQfvOwVSjGA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ASnDxNiy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E890606A31A
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 22:43:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ASnDxNiy
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797892985;
	b=sAX+VLj5a2vdsNT192aQZOm3zjB/3WwBfUAY+3WED9TMMLaVYQF/bDpaAPCC+/Gz6ARP
	 Ce53ATYyPHvXUK5kr/elNAfg6WwWTYFhnLmkTTtMBGaevcYK1Qmli9R/gDhPg/LLpaVyd
	 XyzbadpN7SekHK1isTPLQkkuVBX+mWvCyQRRkr9yXffBdCTQWAIMKbRzG6D94Wdu0MPcM
	 ocp3/xzPkuFVNznnoPmeFXYlYjZWVmfizWrDmnQjq0dACnlyXO8XZ6aYHtSo62LkW1ju6
	 oHB9Dj65zn3vCIBUlxvLs5eS2n8Ms/EuxsbojT7zaOJxJ4uVT+jsu4ciauzE9LdAwYg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797892985;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=TSkc4B/I27tD1kPYmui2V5PR4TObfRHaT5IRUltY4ak=;
	b=y9Deai84LwT/WTYCVfoeaRxl/j4RXwfwR9PlAh0EmtNw8HVC4gkUAkaPSmzol8aNqEiV
	 FXCiE3x15ag1fZ87l+Nr+mfdd2VlehsK4wJRA2e2MjctVqxp3c2G7c032a0B/a97UIsBf
	 w1gvvsMypzRG27RFs53Bom+zbXvHFEVv5+kNn+Ig0tBvINVRPPTfjPsASxQsmCqW2g+c4
	 Suh+pAPrJgUVuy/OGuy9O783D4IpymnGNkTfDDdLlOVVor2Laqe7ZKvx824VV3yf6F19w
	 4Lrr9ucM9QLZb+VAUAw9PydQI0+5rJmCcGkGo0vKPp7ABxwlYnD6p1kvAbIyxbz0wGw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E14211F000D9;
	Mon, 21 Dec 2026 22:43:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797892985;
	bh=TSkc4B/I27tD1kPYmui2V5PR4TObfRHaT5IRUltY4ak=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=ASnDxNiyD1hLqDpSZMBQJW0eA1KSRQJAnpd6ff/WipmXLs6FN4Li1ziTcjSITFzwb
	 /APZ2dirE5LoZEB6cBEGL1/cbVushUrqnpm6XiRWeEnokBnhLL3aEVgQL5wKGuXPyO
	 m6miW/2P8l2jnc9bhNY7EM6rC0pwHEcp2OhCzXBTmj1aYGxvJ2EiJ9k2/Vji4zI8au
	 5/WoNuqtpn9EvB+CUKVfQxVFDmnxVwS7pennvYBEFm626K7KTq+F368XbCANnfzwTb
	 myotj8r1VTgpWwJeJiGnH/XAMbspj9F4crAIY59bRdD4ugaPXOSJtTw1QSbYUAU0Jk
	 VgI+ASWS4FPag==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 71F68564B7;
	Mon, 21 Dec 2026 22:43:04 +0000 (UTC)
From: Vincent Jardin via B4 Relay <devnull+vjardin.free.fr@kernel.org>
Date: Mon, 21 Dec 2026 23:42:57 +0100
Subject: [PATCH RFC iproute2-next] ip: vxlan: add the gbp_src option
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261221-for-upstream-vxlan-gbp-src-v1-v1-1-ed0ab95c1367@free.fr>
X-B4-Tracking: v=1; b=H4sIAHCrKWsC/x3MQQrCMBBA0auUWTtgBlqKW8EDuJUuYjOpA5qES
 VoCpXc3unx/8XfIrMIZLt0OyptkiaHBnDqYXzYsjOKagc40GCKDPiquKRdl+8Gtvm3A5Zkw64y
 bwd65cRxsbzwRtEdS9lL//wfcb9dfk6RxLUwYuBaYjuMLUag3JIUAAAA=
To: David Ahern <dsahern@kernel.org>, 
 Stephen Hemminger <stephen@networkplumber.org>
Cc: netdev@vger.kernel.org, Ido Schimmel <idosch@nvidia.com>, 
 Nikolay Aleksandrov <razor@blackwall.org>, 
 Matthieu Baerts <matttbe@kernel.org>, Vincent Jardin <vjardin@free.fr>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797892984; l=4224;
 i=vjardin@free.fr; s=20260525; h=from:subject:message-id;
 bh=vOaJJ+f0rs8ACNDfRVTVCIdO9KD9wXd+xxbjOL+rMwc=;
 b=Td7Mgp7NFTlNZi5tha8LsK7s2fdDe3SalYVxhTsnbdp3gD6giTxIezaVUEWnezqh7U6SMZU67
 KSCivMaIPPbBwYE4l2CHCG9h+hFmZ0FJHtbS9g4tZTUreYxzK+Dxrsi
X-Developer-Key: i=vjardin@free.fr; a=ed25519;
 pk=hppgLeFpGpKOi7LNwGEZ4jOYofJCoGd4Jf1ltAabiLw=
X-Endpoint-Received: by B4 Relay for vjardin@free.fr/20260525 with
 auth_id=871
X-Original-From: Vincent Jardin <vjardin@free.fr>
Reply-To: vjardin@free.fr
Content-Transfer-Encoding: 7bit

From: Vincent Jardin <vjardin@free.fr>

A VXLAN device with GBP in external mode sends a routed packet with
only the Group Policy ID of a VXLAN option of its tunnel metadata: the
group of the route, which every sender to that destination shares,
while micro-segmentation needs the group of the sender.

Add the gbp_src option for the kernel attribute IFLA_VXLAN_GBP_SRC:
with "gbp_src mark", the device sends the mark of a packet whose tunnel
metadata has no VXLAN option, so that a rule can give each sender its
group.

"gbp_src none" is the default.

  ip link add vx0 type vxlan external gbp gbp_src mark dstport 4789
  ip route add 198.51.100.0/24 encap ip id 100 dst 192.0.2.2 dev vx0

Signed-off-by: Vincent Jardin <vjardin@free.fr>
---
The kernel part is the series "vxlan: send the mark as GBP in collect
metadata mode", posted for net-next:

  https://lore.kernel.org/r/20261221-for-upstream-vxlan-gbp-src-v1-v1-0-66700760c020@free.fr

It adds IFLA_VXLAN_GBP_SRC to if_link.h. This patch does not update
the uAPI header. The selftest of that series, test_vxlan_gbp_src.sh,
uses this option.

The uAPI variant is here:

https://github.com/vjardin/iproute2/tree/vxlan-gbp-src-v1%2Buapi
---
 ip/iplink_vxlan.c     | 23 +++++++++++++++++++++++
 man/man8/ip-link.8.in | 24 ++++++++++++++++++++++++
 2 files changed, 47 insertions(+)

diff --git a/ip/iplink_vxlan.c b/ip/iplink_vxlan.c
index a6e95398..be39be3e 100644
--- a/ip/iplink_vxlan.c
+++ b/ip/iplink_vxlan.c
@@ -67,6 +67,7 @@ static void print_explain(FILE *f)
 		"		[ [no]remcsumtx ] [ [no]remcsumrx ]\n"
 		"		[ [no]localbypass ]\n"
 		"		[ [no]external ] [ gbp ] [ gpe ]\n"
+		"		[ gbp_src { none | mark } ]\n"
 		"		[ [no]vnifilter ]\n"
 		"		[ [no]mcroute ]\n"
 		"\n"
@@ -365,6 +366,19 @@ static int vxlan_parse_opt(struct link_util *lu, int argc, char **argv,
 			metadata = 0;
 			addattr8(n, 1024, IFLA_VXLAN_COLLECT_METADATA,
 				 metadata);
+		} else if (strcmp(*argv, "gbp_src") == 0) {
+			__u32 src;
+
+			NEXT_ARG();
+			check_duparg(&attrs, IFLA_VXLAN_GBP_SRC, "gbp_src",
+				     *argv);
+			if (strcmp(*argv, "none") == 0)
+				src = VXLAN_GBP_SRC_NONE;
+			else if (strcmp(*argv, "mark") == 0)
+				src = VXLAN_GBP_SRC_MARK;
+			else
+				invarg("gbp_src", *argv);
+			addattr32(n, 1024, IFLA_VXLAN_GBP_SRC, src);
 		} else if (!matches(*argv, "gbp")) {
 			check_duparg(&attrs, IFLA_VXLAN_GBP, *argv, *argv);
 			addattr_l(n, 1024, IFLA_VXLAN_GBP, NULL, 0);
@@ -633,6 +647,15 @@ static void vxlan_print_opt(struct link_util *lu, FILE *f, struct rtattr *tb[])
 
 	if (tb[IFLA_VXLAN_GBP])
 		print_null(PRINT_ANY, "gbp", "gbp ", NULL);
+	if (tb[IFLA_VXLAN_GBP_SRC]) {
+		__u32 src = rta_getattr_u32(tb[IFLA_VXLAN_GBP_SRC]);
+
+		if (src == VXLAN_GBP_SRC_MARK)
+			print_string(PRINT_ANY, "gbp_src", "gbp_src %s ",
+				     "mark");
+		else
+			print_string(PRINT_JSON, "gbp_src", NULL, "none");
+	}
 	if (tb[IFLA_VXLAN_GPE])
 		print_null(PRINT_ANY, "gpe", "gpe ", NULL);
 
diff --git a/man/man8/ip-link.8.in b/man/man8/ip-link.8.in
index 955f24dc..4a22b3cf 100644
--- a/man/man8/ip-link.8.in
+++ b/man/man8/ip-link.8.in
@@ -701,6 +701,8 @@ the following additional arguments are supported:
 ] [
 .B gbp
 ] [
+.BR gbp_src " { " none " | " mark " }"
+] [
 .B gpe
 ] [
 .RB [ no ] vnifilter
@@ -890,6 +892,28 @@ Example:
 
 .in -4
 
+.sp
+.BR gbp_src " { " none " | " mark " }"
+- selects the Group Policy ID of the packets that a device in
+.B external
+mode sends when their tunnel metadata has no VXLAN option, as with a route
+that has an
+.B encap ip
+without
+.BR vxlan_opts .
+With
+.BR none ,
+the default, they have no Group Policy ID. With
+.BR mark ,
+they have the mark of the packet, as the packets of a device that is not in
+.B external
+mode. A VXLAN option of the tunnel metadata is always preferred. Only
+supported together with the
+.B external
+and
+.B gbp
+keywords.
+
 .sp
 .B gpe
 - enables the Generic Protocol extension (VXLAN-GPE). Currently, this is

---
base-commit: 69369c5c2f627718637aa0af5f3bf4501860194e
change-id: 20261221-for-upstream-vxlan-gbp-src-v1-5dd886a51f22

Best regards,
-- 
Vincent Jardin <vjardin@free.fr>


