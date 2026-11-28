Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795892119;
	b=espgUqafUwxkBYuILXKg0pwBo7OO1nWPPZK0RoQeHkE2gx0Wx80JsR/hxaqF2s3HEIVP
	 iqs+xcbKYbdqVXXquzjxWX1fE90uP0HGHTP2GHpLDNWXgcrSmPp78KsaE/8qrsGQoC6tR
	 de1HnVxHOUIsdUhhV+bqG+p9p3sTfbtr2X9fJqKNrm5qyDKthSBedwraFtJD+p/k1TvAe
	 363r/NQBUzHD/SKgdQ595Ib8z74fyChpjR2fNcW7mZXU3XyUkN7voNdHEizsp+Oo7/7D7
	 ajv0sFzsyQkYPAVpGiVtzU0X1Ho4PSlHgLXCmvjXtPA/2UOIW0/kE4YUeVk0AYSZaMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795892119;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IxKnP4Qe8OB2oIuJ/DJoCJ60gHBN8LD3dJtqk0Qybac=;
	b=g8HqHX7zvR+fo2zWS98eGW+usm3LibM62dM8cbUBs0LM73iERQ6WPfcWXqCO4ZvroMaR
	 lWq9trbMys1H5Z0qV9Ejm2lMyapl1b8AwEhgnNTEnZ5NWgLY199AICrLHyEP4hIFF7bT6
	 wOWphz25kJg95vc2IawcR0GFdaXkd8WVbBbpsUipGje1fqxwKAnzeEX0psum0i85cc1VC
	 PICl1EesBuAX/EODx9qpJZZ7pVx0TbA4mrbX8eDxqId7QSllTdzzelYpG5x1Hr3dRmtsF
	 03vVoVUTowVipWK/p7oSzgrrGsoTymljIXV95EAGbnzsxOoiT1RFja9+nuti104akhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="vZ/YK3Hl";
	arc=none smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E35E606A321
	for <netdev@vger.kernel.org>; Sat, 28 Nov 2026 18:55:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E35E606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=vZ/YK3Hl
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b87a240de3so11456218a12.1
        for <netdev@vger.kernel.org>; Sat, 28 Nov 2026 10:55:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795892117; x=1796496917; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IxKnP4Qe8OB2oIuJ/DJoCJ60gHBN8LD3dJtqk0Qybac=;
        b=vZ/YK3Hlm4zbSByVlzP5NnruTL054h8TpuetWRJUsw7hUU8SEssdE7M4OJfjpgR18b
         j5PgqusHb0a2RFfxvgsTkJj+fHYHockFMm2Qh56nlpbvBxKK98wfkbNEvhZF3VHU6wBE
         4O81wmO7m5O+AY2m5Y4FKAKkR09UevD4K03DMklkLOMo9FzBlbZMk5hEm7MSUNOdeigX
         VjZBdQRdY0H7pOKr6aYZGgsTf3A+JesUuY/qPASWJcShU4Z93U4+P7fj2Fb1M7mYhUMj
         E1pvI+1ASMTt/Vr3wrLsmzY+G4Vh41j8Rd2IpEYRm6xGhbhTnaVv3kXhEQKz5tUYjP/p
         h/TQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795892117; x=1796496917;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IxKnP4Qe8OB2oIuJ/DJoCJ60gHBN8LD3dJtqk0Qybac=;
        b=gjZm9yO0e4XuJ5MDKUltNbn6VrdkDKTEOecLzXRhfWFPEs3BVxfqpnoDR6BsXqzyWQ
         B5OmkuTHm2NE2dciH8Q5eZOx6lzQPIPsK3mNPRUo1I7qrRmlmaiqWzcoOaZPz5R/bpim
         uAFH0XV8+eLtpQcOrCtqOwy0ejJXJ5c5BfBe3+WKsCRNYAPCq4G2iXf+vJQ5jwHQonRm
         w3a5Xm1iF8TjzeW4k7GK6QnmcEwwv1AjTTuxvg6P3slHYlNVGye8+Ouq1dHnxLXive9s
         5dPEZtfYZuQdoc0tPKoBSlDfFsCoz5M6WEId5y36pv+2qsf+Fi0rIKX+qrl+79JwO+U0
         i3+g==
X-Forwarded-Encrypted: i=1; AL+hErFeh5m3vKgfygHjvfVzrzcvboyEBjxzxzD7++DmdXk4tvO4SYsuW3Rodl2RHX0gnMmj6OlxPTU=@vger.kernel.org
X-Gm-Message-State: APuU4Z84hluXUUt5Nwe+y8YZZthSOuGoiXl/tMg92Sv4chGsAWHsBByp
	EYRKRM/ZZBCf/E5Zt/CxU96l554K1syJrNlOb2CMAdhb/fnKcqcvxbPLLYSnyz3igA==
X-Gm-Gg: AZFdTZf10nriEluO2hQbBMYFhqMXpvs75jNpGSHiVhrz1ub2rTaTwPFg7Dw+Mg7tvSv
	GEMQO5mgP6Mg2gfKDANuE90b1Z6zpdV60FsTTSmwqjaNBzHBEdmA+FoUSWt/tevDX4altVElxHm
	gnei5Zi7aD2Md9Ci2s1as/KLZHCeyd2QqABx2KW+Y+bBe30oGDdfRUGRnKiYNBBmDVFuKnO+t/9
	LEQele7hgfPirT9wgZCjbOAa8+pOVuVIs7eeVLDucHEZ+q1VW2FLjvULW8cRvW1XszqwefqViDi
	M3Kt0C2jT+FBJb+1iHhURJ37i/o5wfFrcI7+7djwDp7oN/CMhv9lu5rCDQcu7KCYhYUzzUnEMtw
	BdBYilvNW+sCV4HY0FVYZbKwuwLXpQgd/M+GnMcffH/I1WOKAxHgkHMF1BcdxzTaWSpgfkZJfpp
	9aRjZk4VaIOWA/PfedrPX1Nrr/PQLFmuke5FewrGJiwXCoo3XpCV6IloxX6qA0ghLMC94pTZgzB
	pmlQyWg9imd1qP2R2BiB2Mrx1nl2soOWQfeixPT7GHNSAy1OKbr6p0+R9h+ZJQGz6h6Ony37CNv
	vLWiKQuVkmXHtvT/hGopVFjckKOsVVH69G0udQC2+MNUI7gjkBpxpeqg3ZOgaWPwmKujjGPj7NT
	cscYPm6lZS1w7tvZKo0VXlP7Rphr3M0E6ohF46q6aZk/KRiKe3OQq1/t+BTGZcb4f+0e6FqBvnX
	hYMmkXPcBsxa2l4sAbOgW7wgotZ5kQS4YDYO2PDv4QCos4iS5RhG+Qqfw7zHNDAvP8GY9U3/jgs
	UT1FsmCs9pntFH5JRovf3ECgrdigxWMdt9pxDyeJ6KEHRFB9RvSB+Mf6I+0mRej8of9T5PzMXmc
	v6m0Ulwgb8GQBg==
X-Received: by 2002:a17:906:1b45:b0:c4c:f85f:aa2b with SMTP id a640c23a62f3a-c513a817fc7mr1691030166b.24.1795892117061;
        Sat, 28 Nov 2026 10:55:17 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.145.248])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51fcffdcf0sm10555066b.26.2026.11.28.10.55.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 10:55:16 -0800 (PST)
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
	linux-kernel@vger.kernel.org
Subject: [PATCH net] net: dsa: tag_8021q: clear the context when dsa_tag_8021q_register() fails
Date: Sat, 28 Nov 2026 19:55:20 +0100
Message-ID: <20261128185520.852955-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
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

dsa_tag_8021q_register() points ds->tag_8021q_ctx at the new context
before it sets the ports up, and on a failure frees the context but
leaves the pointer. dsa_switch_tag_8021q_vlan_add() and
dsa_switch_tag_8021q_vlan_del() read a non-NULL ds->tag_8021q_ctx as
"this switch uses tag_8021q", so a later tag_8021q VLAN notification
walks the freed ctx->vlans and can add an entry to it.

felix keeps running after such a failure: when the change to
ocelot-8021q fails, it stays on its NPI tagger. A bridge join or leave
on an sja1105 or vsc73xx port in another tree then broadcasts a
tag_8021q VLAN, which reaches the freed context through felix's CPU
port.

The failure also leaks the CPU and DSA port entries of the context,
and the ports set up before the failing one keep their standalone VLAN
on the user port, the CPU port and the conduit's RX filter. This also
happens when sja1105 or vsc73xx fail to probe on a bus error.

Tear down the ports that were set up when one fails, free the CPU and
DSA port entries the failing port left, and clear ds->tag_8021q_ctx
before freeing the context.

Found by an LLM review (Claude), and reproduced in QEMU with dsa_loop.

Fixes: c64b9c05045a ("net: dsa: tag_8021q: add proper cross-chip notifier support")
Fixes: e095493091e8 ("net: dsa: tag_8021q: avoid leaking ctx on dsa_tag_8021q_register() error path")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
How it is triggered: a local administrator changes a felix switch to
ocelot-8021q through dsa/tagging in sysfs and an allocation fails
during the change; the use-after-free then needs a bridge join or leave
on an sja1105 or vsc73xx switch in another DSA tree of the same system.
The leaks also follow an SPI or MDIO error while sja1105 or vsc73xx
probe. Reachability: felix for the use-after-free, sja1105 and
vsc73xx at probe for the leaks. Impact: use-after-free read and
write of struct dsa_8021q_context; otherwise leaked memory and
conduit VLAN filter entries.
CVSS 3.1: 4.1 AV:L/AC:H/PR:H/UI:N/S:U/C:N/I:N/A:H.
Workaround: none short of the fix.

Reproduced in QEMU (x86_64, KASAN) with dsa_loop given the tag_8021q
ops, a change_tag_protocol that registers tag_8021q, a teardown that
unregisters it while ds->tag_8021q_ctx is set, and a
tag_8021q_vlan_add() that fails for port 2 (a test-only change): on net
28a371228, writing vsc73xx-8021q to dsa/tagging fails with -EIO and the
following rmmod oopses with a KASAN "general protection fault" in
dsa_switch_tag_8021q_vlan_del(); with the fix the write fails the same
way and rmmod is clean (one run).

I used Claude (Anthropic) to help write these patches.
 net/dsa/tag_8021q.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/net/dsa/tag_8021q.c b/net/dsa/tag_8021q.c
index f91646e6024..68a82a545eb 100644
--- a/net/dsa/tag_8021q.c
+++ b/net/dsa/tag_8021q.c
@@ -398,11 +398,17 @@ static int dsa_tag_8021q_setup(struct dsa_switch *ds)
 			dev_err(ds->dev,
 				"Failed to setup VLAN tagging for port %d: %pe\n",
 				port, ERR_PTR(err));
-			return err;
+			goto rollback;
 		}
 	}
 
 	return 0;
+
+rollback:
+	while (port-- > 0)
+		dsa_tag_8021q_port_teardown(ds, port);
+
+	return err;
 }
 
 static void dsa_tag_8021q_teardown(struct dsa_switch *ds)
@@ -417,6 +423,7 @@ static void dsa_tag_8021q_teardown(struct dsa_switch *ds)
 
 int dsa_tag_8021q_register(struct dsa_switch *ds, __be16 proto)
 {
+	struct dsa_tag_8021q_vlan *v, *n;
 	struct dsa_8021q_context *ctx;
 	int err;
 
@@ -438,6 +445,13 @@ int dsa_tag_8021q_register(struct dsa_switch *ds, __be16 proto)
 	return 0;
 
 err_free:
+	/* The CPU and DSA port entries of the port that failed */
+	list_for_each_entry_safe(v, n, &ctx->vlans, list) {
+		list_del(&v->list);
+		kfree(v);
+	}
+
+	ds->tag_8021q_ctx = NULL;
 	kfree(ctx);
 	return err;
 }

base-commit: 28a371228d4eb4857cc31eeb1a0d7d01e9c3ea2f
-- 
2.53.0

