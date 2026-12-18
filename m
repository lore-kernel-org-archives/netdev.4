Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589383;
	b=n8OSOFj9SKwVnNhaOAB9SmgTWiEIc6Jq4JE6+3hPLuidBNEKmCz5siHjpjOjyYbs2qkT
	 ZtXdTsAl/OJS+h1hl4kbUPMaAaj96sk8n1N0MZs4Gl2CjC2WsXC6QEfl16LyZOhTTSAgK
	 7x+eVVrDJnZ1D/yWTLePL/1q91paF3Pm/MjA7Or+TqiDqvIYbvFW+0L7cMu30VidC9aNL
	 lXzrjfKikhjitRoD27jl3EA+vndjBdjONKDZavVUNIukZ7iZ59Ji2I5nxH5nPIM7Siuog
	 PgjYYgQ8jV3HfHLNpq/4Cu8Ul5U36FWOBX9OxqP+ZEEhCaZFILTnDAPE+QENqBdf88A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589383;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eTfn+wPsgJmUb0XbnwLbshtSFWTE0bzB2H71Qjd+eLA=;
	b=u02XCQwv5QntYEhQp5qktLdden6VtcefwVfRuF2thCQVg124kZZDGdT9MZ97rErJKhZB
	 6G0H+zd6MKJZJ5cDYV3yZr43WHl/+no5XKSKowGFgmd7MtBccYKB4rRae/z6UfoNyH9RB
	 VDPgs3B/u3mWGdZKiSdOJwLJ8YptEroZPL7dQVKZ4kIHMw9ZApEooXAcKcU9m1pewKLGo
	 /21DmqQ/6q/K1iTdPDOZ8XtzF9a7xma2RYY3f4mnz9GuUU+5HvFzrEqmGyPAxT4ELYVJj
	 vEf5ZHv0oc+JceSFK59l5oqtrYh21UJ+nWTKrwwXhxo2v9Mr/BLK3pfpiMFIYmsaVzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Nk53RD4A;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 121CD60A382E
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 10:23:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 121CD60A382E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Nk53RD4A
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b547d6c07bso2252479a12.1
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 02:23:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797589381; x=1798194181; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eTfn+wPsgJmUb0XbnwLbshtSFWTE0bzB2H71Qjd+eLA=;
        b=Nk53RD4AllFpE+fTZwSEaNZv+HePqdCYTBNQDDvCXIi1IpTc5CqXvO1AYvNpRldHM7
         A+u+nS1BAcQ3SSj5vXnB/ECMLaZExGUDeQvBuqxZP4jsyLbarBspGgL3JQ0mbLiaG/EZ
         e1VpnXFLasg48/klJ5T1DvWD+yuJQlflrrdGBOLQAtTAU0wICGGuGfZiKQoRJ/jC9QE2
         PDha2hU70zix8L0TdKCi38w2Gejdbk4Q4mI8QFZn5T1xzpevnQ9w3ZDtfFwfDOoBWku9
         ATEa8dAjb6ZMT94KLpNElccNvU4QSOzQ79pyTHM9ruTsIrZf9MIazozAmf5rCFCzDDBM
         wQMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589381; x=1798194181;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eTfn+wPsgJmUb0XbnwLbshtSFWTE0bzB2H71Qjd+eLA=;
        b=XVpWFgYU1g6lvbpQk6rFaSHbgp8/vcrHXnBoSfaLukk6gYuWWKthtuy3fT4Mc16sva
         4oIHmlBcWURysGSUDfbFp3l8ZSPfyJQVFHVKY3OOFKQCykyExEQ8iWjHgJvMEz/h9Hm2
         yGdIhoXDc0lcQKNig8DkbSPKMZyvPgpOyjCYHH3nBHKJyPO34wNYckauwdqrFv7VajQT
         qLUH1oSyUFqXltnX8SlA7bVA6L0xSbtn7qb4IigjwQnd+tLcy0YGY+Mw8AlV0qjxTmEQ
         Tuy6vyhxSz41yq4Xn21ebm5zVHMwYmriwYRaX+h+AOUq0DMV7T9BJeBT5uMmWx2ySZ2N
         VkHg==
X-Forwarded-Encrypted: i=1; AL+hErEcKkSNHhSzTm5kKuz5Im0xL1KLkX+5a+2aQe6OTz1+wKFCVn5nVccZUFbLumrw8Y2kGP4rbvk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGLR1fAUSXLFRnwSyOwLu9V2BzGy8DdWpijZY0RhMR9crxFI47D
	ckBK/0dSRjrqdrfmUWvJi7348JQHKQZDPlREcQrrWlFIxqNjNR33MIWrASYKKX8NMw==
X-Gm-Gg: AZFdTZejaQw9FB6Zztskdrkiy/XqmBht5XrcpbAO/rVBnG3d6AV6DQQ3U+SxWgZpIWS
	7rUJI/tfFa7iL3AAjE9419WiloAIjjACgP3/DhNp9rsR8n1utn8a4KZikIhWCeArez8KEydVvBY
	2TkturB13qqgWDQrLmpo2aUctEBQuyDzU7tEoMDhoVe7cbLm9yRiUq7dAEl3NJayLkkWiKfk9LM
	j0eZS9UEFRL4HkQtrGKa1rJ4VADhuEx6avd4JR2E/UVd4ApTh27JXwcf83j4iQYwpucBHwg1+VR
	WiCBZLIqUHR2LfvfUQOPgexBcmOgbzcrKEX61J7lzfYO3kXUXmx7UXYFITvViRXDOm411g0i2rr
	oUWnO2D33JxdbbHuJuWU0zALhQQfCocsqYf2atMmVHbDY0PvJjvwXbKrR+juvK1Fe5hBLl2VLYl
	PuWsKFAadH5qH2PUdkcTmeozGBajL6OxwZaiZujN5BFULTcWEyq0bPUiYwmlxLhWRpHNvdJtOFs
	8PfaO+xSvkE/B9KzcpOx2vWh0D99nUcmmOytJi+OSNqxElz6XXLgOINQGuLtGgHO+9tqhllNr+U
	7NWB2SwLUnH5pw9LOU8L7wfoXCD2AqX6voEmYy2iuNGjDqpSEyk+4FL3cs1j4u8wGDfjboIsGuB
	E9SlC66Amxx/ksyEtmHQ9TDn2wn9L30yd5QAeD6KlJOb+rsUal4HojcymXqNVFShj8955sBPRWL
	DLbV0iluPhYeF1PQ1AydydIxSsCPhKmK4vAkgKQx9LrA19ZxTJcSLySz/K011CLrfH66wnOsp0d
	RPfSPYeiWTHF602I8JX0s6TbWzuISD3Cz3MogrSJpSB0DcVuKWHtoD6MQdCiKalVQdwnMCMmANh
	/arLar5BwiXQEZxmvTuTw+nIx4qyrJ/Fj2A=
X-Received: by 2002:a05:6402:a403:b0:6bc:186f:6486 with SMTP id 4fb4d7f45d1cf-6cb35f327a5mr2263742a12.30.1797589381452;
        Fri, 18 Dec 2026 02:23:01 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cb28ec5868sm1587666a12.11.2026.12.18.02.23.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:23:01 -0800 (PST)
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
Subject: [PATCH net-next v4 2/2] net: dsa: tag_8021q: clear the context when dsa_tag_8021q_register() fails
Date: Fri, 18 Dec 2026 11:22:58 +0100
Message-ID: <20261218102258.3270851-3-julius@bairaktaris.de>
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

The failure also leaves the ports set up before the failing one with
their standalone VLAN on the user port, the CPU port and the conduit's
RX filter. This also happens when sja1105, vsc73xx or mt7628 fail to
set up tag_8021q at probe.

Tear down the ports that were set up when one fails, and clear
ds->tag_8021q_ctx before freeing the context. The failing port itself
leaves nothing behind on this switch, since
dsa_switch_tag_8021q_vlan_add() undoes its partial work. Free what is
still in ctx->vlans: entries the rollback could not delete, because a
deletion failed on this switch or the notification stopped at an earlier
one.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v4:
- Rebased onto net-next d3b2e59b37b1.
v3:
- Message: the failing port leaves nothing behind on its own switch.
- net-next instead of net, without the Fixes tags.
v2:
- The failing port's own partial add is undone by patch 1. The purge
  in err_free stays for entries the rollback could not delete, and
  its comment says so (Sashiko, Willem de Bruijn).
- Name mt7628 among the drivers that set up tag_8021q at probe
  (Sashiko).
v3: https://lore.kernel.org/netdev/20261212155523.2509590-3-julius@bairaktaris.de/

Reproduced in QEMU (x86_64, KASAN) with dsa_loop given the tag_8021q
ops, a change_tag_protocol that registers tag_8021q, a teardown that
unregisters it while ds->tag_8021q_ctx is set, and a
tag_8021q_vlan_add() that fails for port 2 (test-only): on net
6902a2bb708 without the series, writing vsc73xx-8021q to dsa/tagging
oopses with a KASAN general protection fault in
dsa_switch_tag_8021q_vlan_del() before the write returns; on net-next
82560a7ce5dd with v3, whose code v4 keeps, the write fails with -EIO and
the following rmmod is clean (3 runs).

 net/dsa/tag_8021q.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/net/dsa/tag_8021q.c b/net/dsa/tag_8021q.c
index 239e768c839d..a352ea6385f1 100644
--- a/net/dsa/tag_8021q.c
+++ b/net/dsa/tag_8021q.c
@@ -413,11 +413,17 @@ static int dsa_tag_8021q_setup(struct dsa_switch *ds)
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
@@ -432,6 +438,7 @@ static void dsa_tag_8021q_teardown(struct dsa_switch *ds)
 
 int dsa_tag_8021q_register(struct dsa_switch *ds, __be16 proto)
 {
+	struct dsa_tag_8021q_vlan *v, *n;
 	struct dsa_8021q_context *ctx;
 	int err;
 
@@ -453,6 +460,13 @@ int dsa_tag_8021q_register(struct dsa_switch *ds, __be16 proto)
 	return 0;
 
 err_free:
+	/* Entries the rollback could not delete */
+	list_for_each_entry_safe(v, n, &ctx->vlans, list) {
+		list_del(&v->list);
+		kfree(v);
+	}
+
+	ds->tag_8021q_ctx = NULL;
 	kfree(ctx);
 	return err;
 }
-- 
2.53.0

