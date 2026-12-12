Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797090927;
	b=eBC6JQzfdWktdsH2GbFwLuV9aurTW0Y79SkJUwZYG7+ZsRCPvrm8Zg2GUZlNDS1efUpi
	 6Sz9ZuN+Dag9I3kc2rk2juM0cvSi6OoTTzY+CawR0/STy5utDhCBqh0vvLd4yA9UW1R4Y
	 o5IOTfbGvbY3Ol7jExqSvqZfFKn/U2sWalmJwtwFvOH8YBki30kIOK6o6tqUWwv84uO8e
	 WOt6pJlSFjHKGl9yhChRgpTV+4ylEb/L/gqKM8c5GUi+JdUE2a2ZnyO/2/BL4sZyfYsGI
	 DgVVfE3wo+dBrq7kt0DXANlE8NvVvJi2liRvLLXZ+qemhNGf5ofnRUw1dns3gKBDd6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797090927;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jq+fTxs6QFQKamLQe52V2C2zuDPdJtAkdWfFm8+WgO8=;
	b=PSuA5u6XmdRq/CBsXfWkYqn6o+dP/X2E22GRDdqH+VIPZ+/925kwjWWsKU5H5kP3c1QS
	 Nm8HZKOhwVnQdyUJJKYzZoTXNOntbUE3bu7v5ZzzFz+D0SiWFapZAZomshH7iTHEk4IA7
	 sltjB0cdPFPsOk10EeuyTtdeF9SN36oxmMzF4GCCAyEmR9Av0QJGhf4aSKdsbzZFSS3OH
	 J3Chv4Vdxg2fwY+SjqxET/hBNPPwVTwiQZWGDpQflPmMoCuLyxxI4qBjARN8uRlOuE7RC
	 tQY1TfBn5h5tQ8JCIVSBPtVR0bfIrRn7MqtQcn/azJbwl6jD7OaXaThXzB7R8EW0tkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=IoUVWhXp;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A63E5606A329
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 15:55:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A63E5606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=IoUVWhXp
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c52640e8b95so382689666b.1
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 07:55:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797090925; x=1797695725; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jq+fTxs6QFQKamLQe52V2C2zuDPdJtAkdWfFm8+WgO8=;
        b=IoUVWhXpYO+8qJ+hXIsEGhOaPce/h9yCjwTyrEUkStpn0omqcZBi4llXsmoYAo5p4q
         ckdpNaTnO+7XlOV2KBVfFvnFpUr7TganWvsqS+gM95G3seKApH2rhemNxyVNkX7NiEuS
         TqvlIoRllZSejyHgAX7bdQfdd7O5Kv60loN7peAg96XO1k8ft0XOiB2/TU6KXApCM+8g
         ifapoMkjAAFCD4BRIF5JzQCgmNH9Xn0WWKtNrGYe1KN5SejXPsJ9uH5I6LC7ZI6ElFI6
         7+G/JIRWK26H28RB0vw8gc9CTVqdKzuoBas6PEqGdp+9YL2VhWIk/j3EHLUfOsO6w1iO
         l3yA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797090925; x=1797695725;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jq+fTxs6QFQKamLQe52V2C2zuDPdJtAkdWfFm8+WgO8=;
        b=q8VFMIsTtP5rrrEeSMBij/jQopX9ne5jYNQbrxZah6mWhokX+qanZaVzw0Rebc1xqp
         Dx/1U1YK9gMmYEZQGZwAOroXXYtsr2marCJpiPAviFc9PbHMWgY5mpR5uZuIsNFDdseA
         VaVC1GkF515aRnTWbFJTLjlfKKhtvMRxGBGWIY6xsw/+9OjJL+zBwhTuivPEvRXvwhKv
         b7X5s6pvb7DAiOP6ITGCsuN7JyAlJdXrrsJnRr5eaviKS+5jA8eUguQd26lP+ebysduM
         Jrcm1HbxEnqp37bRj/QCTwLCkJJ/i/EsViaD8O6ffkpOnOjFKNT2jO8WX9doYCJMPC15
         9REg==
X-Forwarded-Encrypted: i=1; AL+hErH6mhVtSxrEATWmuQB6urIEgkhDnYnAPDPvQjsgbhqLIw2NWDV/69LhYP+Tk402K9tFW7fb/8U=@vger.kernel.org
X-Gm-Message-State: AB4q+uERfbkdq6bMI0LthzTANsPft4nVlzkOBKsdhY4zo18fZnn7soEA
	9zjGrkqkPpsnIVTawuXXR7h8XRvp1qKO1XkmtopdWnTz3B8WEgJbA5Two/lyDGAADg==
X-Gm-Gg: AZFdTZcc3hNWdFql4B9vMiQ58c3Nl+3KZWNMmNw/tw2mnjCSR99Pnpmh2WpF8RDMZuZ
	JZEf2QE8F2Xqd9gwYukRutZ84yBNXmdykT0erew0vrN0082QEoI6fqBC835U0gTzmPPQhZAIYMe
	x36ceIffitq9aRkO46HlElNH6QMNOTQTZqLoPxQgsrE2QTNlpeOorM8btEjrcAaeyE6NjjwX9+p
	ZkG5nCXDuZZvVmtIkFIKyADTVb1o78Fllh/T14ALfN1iLrFkvmbg+h0bITaZVI07aEVIbWeE4lM
	U0eXf5wj7DA/rHqP7okPRweb0pyU5C2G38WsoPvlpXhRmVtm2B+btdPQ/YfxaK+SEl/VSTzahCT
	Z/EJsaPfQDUZE/+Ggdi38qFU0BNBtq916d41AIG0mlUors5lvECitC9+PGyvGYKF79y90MltyHq
	RImp4EaXLouhHLoLB4rB6sbyfXCb1PPpX0FgRsFOsax5yZ50DBtZdT1sbNXRfdbvn5uc7ujvyOa
	JEDFvAo46YlIBY8N5f2GvxImP9tXz7rCNFcVhSyaR8GTGQ0EwAFcm1bdhw3NGU71gfiPN4GqzL7
	qYPH0ipOMUEBV1zYGkfbnVsRZ1F4SPV4AX6xw34UNHdPbj0ZrEq36Ax65dkgfoBGKsXubQiaUIU
	dXFe1VKyBEcJ1kzEBU0O7ss7qEbPIwS79EuvBcgdwuHKcFFVoYdxDth8Voa8KqOFn/7TgeoDBe1
	EA4VuJJaxE3Fj8x8ENOcknzRG8j8VGKr+dedWs6sdfdcu9cdiB9XtJPzrT1pjQbofLs7ayasNov
	9BrS+HmmKVe7ILtAU65WNskgy+HldkazlZ+YkNWKYq5pQasOfwe6pmJjeGEB9yj7sDeTNJRjXeb
	vbNk7IlNuF4=
X-Received: by 2002:a17:907:2d0d:b0:c55:4ffb:cd9c with SMTP id a640c23a62f3a-c55f39a42ccmr84375866b.29.1797090925012;
        Sat, 12 Dec 2026 07:55:25 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([202.71.146.25])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0bc93f2sm200308866b.81.2026.12.12.07.55.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 07:55:24 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	netdev@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Pawel Dembicki <paweldembicki@gmail.com>,
	Joris Vaisvila <joey@tinyisr.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next v3 1/2] net: dsa: tag_8021q: undo a partial VLAN add on the ports of a switch
Date: Sat, 12 Dec 2026 16:55:22 +0100
Message-ID: <20261212155523.2509590-2-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212155523.2509590-1-julius@bairaktaris.de>
References: <20261212155523.2509590-1-julius@bairaktaris.de>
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

dsa_switch_tag_8021q_vlan_add() walks the ports of a switch, adds the
VLAN to the target user port and to every CPU and DSA port, and returns
on the first error without undoing the ports already done. The caller
treats the notification as failed and does not delete the VLAN, so a
user port can keep a tag_8021q VLAN as its PVID without its CPU and DSA
port entries, and an earlier CPU or DSA port keeps an entry and a
reference nobody drops.

This happens when the second step fails after the first succeeded: a
user port numbered below the CPU port, or a second CPU or DSA port.
dsa_tag_8021q_register(), dsa_tag_8021q_bridge_join() and
dsa_tag_8021q_bridge_leave() all add VLANs this way. On felix the
standalone VLAN of a user port is a set of VCAP rules, which stay
installed after felix falls back to its NPI tagger.

Add the VLAN to the CPU and DSA ports first and to the user port last,
and on an error delete it from the CPU and DSA ports already done. The
user port then gets the VLAN only once its CPU and DSA ports carry it,
and a failure on a CPU or DSA port leaves the user port's VLANs and PVID
as they were. Deleting the VLAN from the user port instead would not
bring back its previous PVID on sja1105 and vsc73xx. Deletion now goes
in the reverse order, user port first.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v3:
- Add the VLAN to the CPU and DSA ports first and to the user port
  last, so that a failure no longer deletes it from the user port,
  whose earlier PVID sja1105 and vsc73xx do not restore (Sashiko).
  Deletion in the reverse order.
- net-next instead of net, without the Fixes tag; rebased on
  82560a7ce5dd.
v2: new. Sashiko's review and Willem de Bruijn's review of v1 found
that the partial add of the failing port is not undone.

Reproduced in QEMU (x86_64, KASAN) with dsa_loop given the tag_8021q
ops and a CPU-port tag_8021q_vlan_add() that fails once (test-only),
on net-next 82560a7ce5dd with the series, 3 runs each: a failed
tag_8021q register and a failed bridge join leave no VLAN added
without a delete, and the failed join does not touch lan1, whose PVID
stays its standalone VLAN 3072. On net without the series the join
leaves VLAN 3088 as the PVID of lan1; with v2 that VLAN is deleted
again and lan1 has no PVID left (one run each).

 net/dsa/tag_8021q.c | 52 +++++++++++++++++++++++++++++----------------
 1 file changed, 34 insertions(+), 18 deletions(-)

diff --git a/net/dsa/tag_8021q.c b/net/dsa/tag_8021q.c
index f91646e60246..3db36dd73951 100644
--- a/net/dsa/tag_8021q.c
+++ b/net/dsa/tag_8021q.c
@@ -207,13 +207,6 @@ static int dsa_port_do_tag_8021q_vlan_del(struct dsa_port *dp, u16 vid)
 	return 0;
 }
 
-static bool
-dsa_port_tag_8021q_vlan_match(struct dsa_port *dp,
-			      struct dsa_notifier_tag_8021q_vlan_info *info)
-{
-	return dsa_port_is_dsa(dp) || dsa_port_is_cpu(dp) || dp == info->dp;
-}
-
 int dsa_switch_tag_8021q_vlan_add(struct dsa_switch *ds,
 				  struct dsa_notifier_tag_8021q_vlan_info *info)
 {
@@ -228,22 +221,36 @@ int dsa_switch_tag_8021q_vlan_add(struct dsa_switch *ds,
 	if (!ds->ops->tag_8021q_vlan_add || !ds->tag_8021q_ctx)
 		return 0;
 
+	/* The CPU and DSA ports first and the user port last: the user port
+	 * takes the VLAN as its PVID only once the path to the CPU carries
+	 * it, so a failure never has to take the VLAN away from it again.
+	 */
 	dsa_switch_for_each_port(dp, ds) {
-		if (dsa_port_tag_8021q_vlan_match(dp, info)) {
-			u16 flags = 0;
-
-			if (dsa_port_is_user(dp))
-				flags |= BRIDGE_VLAN_INFO_UNTAGGED |
-					 BRIDGE_VLAN_INFO_PVID;
-
-			err = dsa_port_do_tag_8021q_vlan_add(dp, info->vid,
-							     flags);
+		if (dsa_port_is_cpu(dp) || dsa_port_is_dsa(dp)) {
+			err = dsa_port_do_tag_8021q_vlan_add(dp, info->vid, 0);
 			if (err)
-				return err;
+				goto rollback;
 		}
 	}
 
+	if (info->dp->ds == ds) {
+		struct dsa_port *user_dp = dsa_to_port(ds, info->dp->index);
+
+		err = dsa_port_do_tag_8021q_vlan_add(user_dp, info->vid,
+						     BRIDGE_VLAN_INFO_UNTAGGED |
+						     BRIDGE_VLAN_INFO_PVID);
+		if (err)
+			goto rollback;
+	}
+
 	return 0;
+
+rollback:
+	dsa_switch_for_each_port_continue_reverse(dp, ds)
+		if (dsa_port_is_cpu(dp) || dsa_port_is_dsa(dp))
+			dsa_port_do_tag_8021q_vlan_del(dp, info->vid);
+
+	return err;
 }
 
 int dsa_switch_tag_8021q_vlan_del(struct dsa_switch *ds,
@@ -255,8 +262,17 @@ int dsa_switch_tag_8021q_vlan_del(struct dsa_switch *ds,
 	if (!ds->ops->tag_8021q_vlan_del || !ds->tag_8021q_ctx)
 		return 0;
 
+	/* The reverse order of dsa_switch_tag_8021q_vlan_add() */
+	if (info->dp->ds == ds) {
+		struct dsa_port *user_dp = dsa_to_port(ds, info->dp->index);
+
+		err = dsa_port_do_tag_8021q_vlan_del(user_dp, info->vid);
+		if (err)
+			return err;
+	}
+
 	dsa_switch_for_each_port(dp, ds) {
-		if (dsa_port_tag_8021q_vlan_match(dp, info)) {
+		if (dsa_port_is_cpu(dp) || dsa_port_is_dsa(dp)) {
 			err = dsa_port_do_tag_8021q_vlan_del(dp, info->vid);
 			if (err)
 				return err;
-- 
2.53.0

