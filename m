Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589382;
	b=0aG5wOKXig/GFrmXxgMY7XaTXSRIa66Fu10Fs+OhMmMcJadsIABqA1isfIj380XieGQ6
	 LkOYvsg2Ed61bTGM6Q2a1+On1gQE6MlOKOFotx5gXdjyxFr3tfnvvRHIijFmzvGfYf1c2
	 QLgQ4Dk/OYWSUz+2OQXQD9H1lMNF2E8I8wsUIeze+xk3b5Q+qjXpmx6As9oz5PX0QipQE
	 FAicAvo3S+n8E4rBY4Pt/U6b21A+jrvy9j/Gxd9uEreQvn8TTi79poxnPbfvJ8LjLIxpv
	 fvD1WG1JgE2i4ZFzVWWwro7QnupG5cOKI7ubsWRttuUTwWlkuso3pRU8klW4MbQ57eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589382;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ku2cu5k0O2sMvJYuT5nl2FubI3ybu1TCJgCkd/STmVo=;
	b=Ug6LfBErTop7TB5+CtIE08FdjwTDkx8NDzAGaeY8UjihuGjnHfnXpgl4GAZPD4RC0/Zq
	 zMwgnjCh/uMi5C4Q38izg8jXZnIu2sFR4FX0+PBHSoYOqbXrnOXu3tDYrOyZXYEJ/a0ee
	 L2Mi1HCvXnI7zJ7737zQuyFtIEynkyD0Xe9djQLFBYJf8HtnHorrdro5m56+Qh6xQvfmO
	 5E60cNAR0kM4u7guJQT6A9rfWCk3wVAs+IUhOeKQL88tw1UVXW+lgwwcEUjcndAHc9HM/
	 9YBjvrcfDOecRlh+ZM3oNWYh3pQkMkYjAyN06CoBgMjyWVSDas84wy5AKYdhc38lU5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=OeXkkfjx;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64F9D606A68C
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 10:23:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64F9D606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=OeXkkfjx
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b8977f2785so2009831a12.3
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 02:23:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797589381; x=1798194181; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ku2cu5k0O2sMvJYuT5nl2FubI3ybu1TCJgCkd/STmVo=;
        b=OeXkkfjx7xzwfZqkbPtqFSk4A6zOPo0TsleHkJRuIlctVCFcbMFvsHiy6MLyfP88xp
         9W0lUCnxbmuL39YNObs0PQeJgYkvi9/OM5rgWYIfJD1zd6nPGI+GO2eMEKMVBn8LJZeb
         oKRI1T4B9Dbpn2YdPePPueT3xv1hn2vpoVlR4W9A66aXDf6a120Y6M/4goIcE06Ol5gl
         UusutlMSCCrnxcfNVliMSLc7rQub2HbCLZmxyZg1forHkNiqdj9CJ17gxVgCfX5T0Duy
         FStn4wi2Llo+H4tayi2abXz+0SZlOcrY1csIzB3E4dcl5/lgXP3r5Anfvv1V0BJ7LF8P
         a7hQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589381; x=1798194181;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ku2cu5k0O2sMvJYuT5nl2FubI3ybu1TCJgCkd/STmVo=;
        b=VXBz11ddWBvrYEahkMOaWvE4aUzf24I4211XWngcht0K9xBvVaTZW8y6i84PGDzJjn
         bYZiz8/iDxcn+H3XNrN6PAhNs94dMv+mnM0mObpsy0koTi1Ju/CzF8CbKCIyrcU9ItNV
         MxEI4Ij6bcxFJg0veLzzUCSdZ9pppMH6hyMUcNnDvgT8sAPcxy6PNKW5ArANOlIrrTCv
         w3iXhux1BsnkyM6S4jwOsfwiAe0bvuHysYQVPvgBHQp4tEcQ+EB6yfApZW43XgKmzet2
         PfnI4r07Moz37YbpQr8aFVNQzeAb03jEPTYYAuoBCsFPnP9NK+KX+9NTquv0Ou/NYF8b
         DSbA==
X-Forwarded-Encrypted: i=1; AL+hErF09jewjJ2edOONL1/T8zVusD6SfXHqOpRMBo/s5/K09ynEaLZJCzteQ2HeQ0nVSpe+/PkX0J8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFmWP06zODlt0v/+Z5XvNZGjY9IVHT5U0Z+K3nCqhKyRisubPkp
	1kMoythqjkRE3m9plYKURkk2kgZ8h/Rto2MRwtRc3FVIwEkuQdQaWhNLQ87tDoCcRA==
X-Gm-Gg: AZFdTZeI8uvt6xPjAGUiRSODH3gPm+qkvqqsDtyxxST7g9FK5hLRkKv7U5tr6q5qifR
	Nns/ySEn4P5iF9h48u27aWUtoxWqg08nmUS5aggZ10cmKNx9qRBbONvn2aCjVhx+0E4GCAlanaA
	J5wqCnsFCAhlyNGiwesLvDd4lZeRWUoXk72JyG+qFXCqJFKXIPT5KR7bmc86gvkQPRScnSSdG5Y
	k3foJ1el7LN6IQLasIUdikxcp7Y+hY8XCJSYepzoWf5vCTdw5hcFhVg5TgpxdcQ8MM9zh4NU9TV
	WEJ3KxkU03DEt3AISIVu9HslCCcdxGTW+RzAGEWfdtX4F94344ivZSAcngPyos9Oe2LVQpDDEq6
	tLfik3e38vTy4cLsXIoQKBqNSh8SUxTv0r0F1G9QtHhd+Hv+yytkNS5XNpoIyBW+sU1qglodDjX
	szpuzv4Sk9LwjX1nKEfYhGJjt/J18xoPSRBOIUxWyWfNkBXQI56+UeaU4mpNRcJTEFU8Eak6J7y
	fC7I+F28wzVyVy8iksyNV92xVChOp86d2eaLW+LubQVS3UyeSxzyrt4lUiZWAqiYoWdDejeXTPo
	I3+eLixUbd5EWMPTj5ULArQvwc6y5XoD3m+jXK7DIDaEJcv3YQWnH9z8pXYEFGCSU4bABJQMS9d
	V4cBXmqp6Q4a/x+3W7d7ypis87JrwH/0qMeAex3RnlINPV9mnZnFHehQhMlibRztteY3oaQ/PQ4
	PbjK0PX0GmTsdDRpfx0hS58iavVSUKUJl0J7eme6OImmclLsxMvTfxfuk4KnByqudF5QtaCWYcy
	gVdMql9enLtFG+/M8jZbVm02chGrRASBb2+bjuPD8MtSbzPWhnPW9D6+LSTAx6x1NmHRYnnTqEC
	Qi6VQmhdPaLRPIqrefMyIN55e7Fyc7zQUjg=
X-Received: by 2002:a05:6402:42d2:b0:6ba:857e:ae8b with SMTP id 4fb4d7f45d1cf-6ccb0fd749emr923130a12.44.1797589380636;
        Fri, 18 Dec 2026 02:23:00 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cb28ec5868sm1587666a12.11.2026.12.18.02.22.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:22:59 -0800 (PST)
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
Subject: [PATCH net-next v4 1/2] net: dsa: tag_8021q: undo a partial VLAN add on the ports of a switch
Date: Fri, 18 Dec 2026 11:22:57 +0100
Message-ID: <20261218102258.3270851-2-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218102258.3270851-1-julius@bairaktaris.de>
References: <20261218102258.3270851-1-julius@bairaktaris.de>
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
user port then gets the VLAN only after the CPU and DSA ports of its
switch, and a failure on one of those leaves the user port's VLANs and
PVID as they were. Deleting the VLAN from the user port instead would
not bring back its previous PVID on sja1105 and vsc73xx. Deletion now
takes the user port first. Switches notified before the failing one keep
the VLAN: dsa_tree_notify() and dsa_broadcast() do not undo it on them.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v4:
- Comments and message: the order covers the ports of one switch;
  switches notified before the failing one keep the VLAN, which
  dsa_tree_notify() and dsa_broadcast() do not undo; deletion takes the
  user port first, the CPU and DSA ports in the same order as the add
  (Sashiko).
- Rebased onto net-next d3b2e59b37b1.
v3:
- Add the VLAN to the CPU and DSA ports first and to the user port
  last, so that a failure no longer deletes it from the user port,
  whose earlier PVID sja1105 and vsc73xx do not restore (Sashiko).
- net-next instead of net, without the Fixes tag.
v2: new. Sashiko's review and Willem de Bruijn's review of v1 found
that the partial add of the failing port is not undone.
v3: https://lore.kernel.org/netdev/20261212155523.2509590-2-julius@bairaktaris.de/

Reproduced in QEMU (x86_64, KASAN) with dsa_loop given the tag_8021q
ops and a CPU-port tag_8021q_vlan_add() that fails once (test-only),
on net-next 82560a7ce5dd with v3, whose code v4 keeps, 3 runs each:
a failed tag_8021q register and a failed bridge join leave no VLAN
added without a delete, and the failed join does not touch lan1,
whose PVID stays its standalone VLAN 3072. On net without the series
the join leaves VLAN 3088 as the PVID of lan1.

 net/dsa/tag_8021q.c | 51 +++++++++++++++++++++++++++++----------------
 1 file changed, 33 insertions(+), 18 deletions(-)

diff --git a/net/dsa/tag_8021q.c b/net/dsa/tag_8021q.c
index f91646e60246..239e768c839d 100644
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
@@ -228,22 +221,35 @@ int dsa_switch_tag_8021q_vlan_add(struct dsa_switch *ds,
 	if (!ds->ops->tag_8021q_vlan_add || !ds->tag_8021q_ctx)
 		return 0;
 
+	/* This switch's CPU and DSA ports first and the user port last, so a
+	 * failure on one of them is undone here without touching the user port.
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
@@ -255,8 +261,17 @@ int dsa_switch_tag_8021q_vlan_del(struct dsa_switch *ds,
 	if (!ds->ops->tag_8021q_vlan_del || !ds->tag_8021q_ctx)
 		return 0;
 
+	/* The user port first, then this switch's CPU and DSA ports */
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

