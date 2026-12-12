Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797090927;
	b=i6OY8tXuE70aDQ+9nxIedi9+7YaH8Oeh21192jYghR0q+bniJqrbEZDRJcRUlyp5KAfF
	 zn3/RP3deeguKz7mlVevr/kqDAJhSwixzIUgGUuggXXILeX8KrOcw/iIrW1Ug16fBVO0h
	 0YX9EL3nyhJrtKoDMLLVh3p1LSvx7zMjxmny8AiT/YFpwM4149pWe/qyAh4N6MoWwnYuL
	 ILRyz9/Bp2x8ZwRpA+14ky8pujTIo88XfzZgue76POCOSKptniPWPxn3q78ts90EsBPLK
	 d+7b/MQSecrF5JBUcv6pnQJ0L7z58uOAetn5dzgQgh5xurwXh6YtTLm4K0w/gzohSSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797090927;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aOOtC2kiZNJdRTk34auplKZ/e+Pd4NIWitp59pciRuo=;
	b=NxAUiY+soUA1l9PC8zeY+jC/58lK6phOTaMmBqTmyRHjXqa0HLGTNwX5oDkSBVR6rtRY
	 tgCf7WVsRrcz3/NozJ3b2kj48ML6Sn5SYnX+dI5Uhn5hO8CAHIu30q+2JQWWflZ1B3DZG
	 OMKt+UFJ0M6UJm2DMswDAM8Ku/YzA7MiFBhbFMuNgl+Hw3ZxvMcRFh9tIhOP63LMkwK++
	 8iP0UVQoIUXZdEgNQ44NStqu4S4ZndKjOtRX0L71n1K8WL0yubRPD6ULuekpn7QoZklQJ
	 oRxA2rCrqnK5eW52mJus+E3aSR4bTqP3TViz2DLsbypklmXqQqKEDcoQQx8bm9+LdHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=rEtB1j+9;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79C82606A33E
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 15:55:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79C82606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=rEtB1j+9
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c526cd606f0so282121166b.3
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 07:55:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797090926; x=1797695726; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aOOtC2kiZNJdRTk34auplKZ/e+Pd4NIWitp59pciRuo=;
        b=rEtB1j+9Ysho9X2sQGYoIkT0MST9qBxcoq7r2HdGa+lt5oAHes4dsGhmKBYjokxsdo
         /awXDKuprfBLNNPaynvr2dYSLmwQ61CZSOJHac96/oItAVSfL7kuorJmjVVdnjl79ItA
         0i7ccuJG6IHapbKiucjmvjmq1tTXdcYnTMF2xtbuO5YOlEOwnkfTYyN0M35MplR6K0vH
         Mz5X7e9kr3TnZ0qC9N9NeUjgXvKf4aiefCkPyiD0e5dKyihDjh6lUQFJcJ6Oyy9SAK5u
         7qnW1D7vAgnHcokJK0dB2ZxoQG47bvfJ/adS3P3/Cfi51l8DWO2h87ziJhpo3x5utB10
         olcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797090926; x=1797695726;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aOOtC2kiZNJdRTk34auplKZ/e+Pd4NIWitp59pciRuo=;
        b=kzVPlBS+ru+63s6y2wkE2+M0yMLSCZffmy88ZsoAxReaHqNxvzJ3WwxqmQ/fNtPr3z
         y1Ksji/s0wLao/iw/TYdCmNdlH1/YMppQiWshWvzuCTUxC/EOXENQERdihilpJVE2D04
         kgpc6lG8C2aaIQuSZ/X6tGAap45s/ntGRqLxJNDYnxk8knlHfmQGs+XIe5Q202a6sDmG
         FohqQKQuxyHzjd92Fl0JnqDPHwsxodt9b1Nmf/qU4nNaNMYM9eN/E4i6HcOvYdZMvgsy
         IXmzLf0Il8osM3p8ESSbHgBbGw5Xka0eMuh9L0Jp9/rKWuS3RbYw/4hqMOwx96B7pQPY
         0Rcw==
X-Forwarded-Encrypted: i=1; AL+hErHpHJLiESz5NDOkuZgOuurJu3jdMDmO9b8374qOmrLqBZTxncKvcGNXOr5o2tGU7XWrwNmDzDk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGFDKMDV5apocogDIRF9aB1iS7VSmLBjIiEMpHMtvS1iRDkmlXa
	RARUYAh1bLR3z8P1idpWDauTVUGtJsIuZWeUuBllZkICL0qLnFgiTLGeJh3lW31TXw==
X-Gm-Gg: AZFdTZfVIMpSdDhmTAaLKlkzL8ntVuv6xsEdsulxJ1W3V3kNGJz2ZcPID5CDZ0p9afI
	TipK1hFwm6xYHNtJSZlemFzUekWnkzqiYSGB4vzuNpjOl5UzR18DRKscEwvfh4Jt0Cws47bUlYx
	b7MbL0cpvd2+21axjnjXz99tdGAovn/i92ORs/bn0xg3Ud+cRy7pSzvrjwOqAiHmd75/jI8F1/l
	vDgkImhsGTzETWSrdocUt3UgJHzPMnlZn7GLpCgQExa5NBswWehaaOkIy5bPRo0MZYPXtB7IKrS
	BiVy+ju6TOKQ4/f9DZ7X8z1d0GqFxXWVpX2n1airAHsHuTXEwli9FdjkbA7n6QCHh7EaQcZYANw
	SiP80xs4pq/qCy2SDpcCdDXNMMvKuoF/VQmC50rwcsHBm6J9HDX/wfy2rgAyQei3Kv3Mbnl7/Nz
	EHoxGy2wqSeHLNuaQx55kUo7wvfNSzNF3Utz+TwI+2xBNk0cTud/bubExi+2bQmzNLoVi3AAshf
	0aokkb4Cx+LsnjCcVfdEOrTxpXDuHZo5jrC1OO0hV/pGR5ozfpWmfjqyU41oTMuMOI0MhGuAeza
	qbSfssfeZv9QbBVxf9FdXYxjGSX569zwMCi+caTOc0tub1xqIPTfTEeKM1lDQEIsX3SPcjpkAye
	9Ipy1DG3HrfWV/bPuF2dbSpGq1xavSiERJxDc804B9PPF3rjC8BHoHlfmglmIZQo9kVIDb984wF
	pjU3jRYTca1jmgHavHfhukYEp/Bi9zQW3qDE11/hhSPod/TZu2zNPZoQoeDzOTe+3XgCZB4biJj
	GKeGobs2NDks1Utx4DCKlndBWZEkesyTOohPww5zCLiva9zh330V5Twa7jluhtpmWQEL0alYAYa
	0xW9gGUGTt4=
X-Received: by 2002:a17:907:1611:b0:c4d:28ba:f221 with SMTP id a640c23a62f3a-c55f39af0fdmr81010766b.42.1797090925781;
        Sat, 12 Dec 2026 07:55:25 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([202.71.146.25])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0bc93f2sm200308866b.81.2026.12.12.07.55.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 07:55:25 -0800 (PST)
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
Subject: [PATCH net-next v3 2/2] net: dsa: tag_8021q: clear the context when dsa_tag_8021q_register() fails
Date: Sat, 12 Dec 2026 16:55:23 +0100
Message-ID: <20261212155523.2509590-3-julius@bairaktaris.de>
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
v3:
- Message: the failing port leaves nothing behind on its own switch.
- net-next instead of net, without the Fixes tags; rebased on
  82560a7ce5dd.
v2:
- The failing port's own partial add is undone by patch 1. The purge
  in err_free stays for entries the rollback could not delete, and
  its comment says so (Sashiko, Willem de Bruijn).
- Name mt7628 among the drivers that set up tag_8021q at probe
  (Sashiko).

Reproduced in QEMU (x86_64, KASAN) with dsa_loop given the tag_8021q
ops, a change_tag_protocol that registers tag_8021q, a teardown that
unregisters it while ds->tag_8021q_ctx is set, and a
tag_8021q_vlan_add() that fails for port 2 (test-only): on net
6902a2bb708 without the series, writing vsc73xx-8021q to dsa/tagging
oopses with a KASAN general protection fault in
dsa_switch_tag_8021q_vlan_del() before the write returns; on net-next
82560a7ce5dd with the series the write fails with -EIO and the
following rmmod is clean (3 runs).

 net/dsa/tag_8021q.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/net/dsa/tag_8021q.c b/net/dsa/tag_8021q.c
index 3db36dd73951..277ac34ba7d9 100644
--- a/net/dsa/tag_8021q.c
+++ b/net/dsa/tag_8021q.c
@@ -414,11 +414,17 @@ static int dsa_tag_8021q_setup(struct dsa_switch *ds)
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
@@ -433,6 +439,7 @@ static void dsa_tag_8021q_teardown(struct dsa_switch *ds)
 
 int dsa_tag_8021q_register(struct dsa_switch *ds, __be16 proto)
 {
+	struct dsa_tag_8021q_vlan *v, *n;
 	struct dsa_8021q_context *ctx;
 	int err;
 
@@ -454,6 +461,13 @@ int dsa_tag_8021q_register(struct dsa_switch *ds, __be16 proto)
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

