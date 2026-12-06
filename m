Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796545907;
	b=fyPpOQNEGWMnW5aXJ9Ky3ZVN/xlqsW54ipzkjUG2KqfgcCRsGOq2Etl0EMhKEAsVbooX
	 i2eWPvPqR8OK73HuD44DeUYFzC+JgbRiOZB83vF/n5BvQr85QECvRhF8IMPE4r5LBXDfR
	 TgLX3I7Ft26QOd7Nn7fv8tbgfhtvRU5pEazmF0nCl0PLekPGGXpoT2bIIw1eWs3nYCy4j
	 WlU024OJl1yIZKnZp1PYaEAaSMo5JNCsTDwX8bsI87v3ghAz5ZGc7o1hgkfz4UFNmdcx4
	 6W3LgRcg+G0smtBYTQMwQOPXt6E3BoC8QtZrqTxL1gDAaC77pwGW9ly8vunRtNOUJhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796545907;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=I9VSuVJxxXQISLUlPJ9Je5JO5kVHUdoNI00dQxds+js=;
	b=1Ua8qycPZTA0B34Gjdh1q4sEJOE1Qhx0TZxkNLw0Na8tunCRh1r5ytODXqvBvZR48WuB
	 6I08ud+HO1iYISdKrClpiRVEG4h3m73bOEjkJA4V1ECtL5lEXzuJJKHwO00Ttd5qpMXQY
	 0nZdBSBvjqqebBQs7yVR4pMAEJCGCXpDcFa98eHMSvQRmKbylDHR27n/cbxTfAa78ua9G
	 Gv8FiC5wj5eMGOtmYLG9r5MTO/Eg2Fh49yRhpfHHQ4zY4YPev/iJElYkruHCyve3uyLkN
	 P1NiQ9ioJdk2ubn6yDAXkE9uvtNysCAOsaSZamyXHf3jA55g7QxMskUD6+emRnGC5Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=aN88UK69;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DF66606A339
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 08:31:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DF66606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=aN88UK69
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b547d6c07bso2816665a12.1
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 00:31:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796545906; x=1797150706; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I9VSuVJxxXQISLUlPJ9Je5JO5kVHUdoNI00dQxds+js=;
        b=aN88UK69ACezrygtsjbvjROx4q8QkcWpbfop8iK8RtDRr1KFHylUhKqm7chqJ7yaj2
         Rdqa/G0hGToIwGJ4FflpVfs4+uafsMO426fHYutERXGwKbskCYJPYmuUWOVc0IaUduYC
         GP2nFFrdp9j6WetJfP/iXD/RqDsww7wx4MR7rcjQ0u4ic3c2EQeUbFZigcvVUunYRgvn
         22ZuXQMmeQbpn4EhuEqu39f4Q5OW7HfnMj5f7RkM8kuErwfNV/quH7C9XUw4Ci+xuQW6
         eWzC249D5zSHw5EwjuHHOAU7h3S4NeMMgMuxYwZJjpdhjcdM4h+BWsbwKB2X1sVCknVv
         eDnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796545906; x=1797150706;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=I9VSuVJxxXQISLUlPJ9Je5JO5kVHUdoNI00dQxds+js=;
        b=PeqVSXeub0KOPfCKP9CEfZhh5g/MZa2yz1TvUSf8035zsN8hBHCyy76iiQKuBiV4r7
         eZUxulYd/8HdqP1w0s6Ot/pvSMWXMaII3O1HlFpYn8MKFyjcFNR44XPVGgZu7Z2n0FjY
         Pp0b7HPllsV4HisV3ZQg12UWckQq3B40Nz/wO7QQi6aL9IA2PwjpyBd+g+QXn7l0ROvL
         6/gl5cR4Vz9SjRBs9+BI2W1M9C4UZkk0YM+DOBWGfF/GeoRMDHCDu4PqCsd9oCVb3yM2
         PbHVGdcr+an5SKk7egY4UBjuYKK/IC5uf8+xzynsGUs9zp6DQC+Wqnvcvq4cmmyJxs0l
         eWNg==
X-Forwarded-Encrypted: i=1; AL+hErFhuPsvNDaRZ+OryxP68Xu3WdQbaopfl6/SpIVvSrDjrizUd259br1D1ZDMrSFVUHiGpWMSgGw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEwT5HvGzFtgWoB+XUVKIgJU2OF01T/XAtIynWTOft5bU2LLxq0
	KCF6si4wcu7IDxe+OSV3kuVhOI0P3YxYM9x0L/GU/6GWFctbPbH+bCoXjTZvTKGubQ==
X-Gm-Gg: AZFdTZcuk/atjipk4ymACzcPMpNom/dtZlLI3LewzD88Yv4CRLN3+6BPJtTLkw8Y2Fz
	6vHubExHS4aPvC/Y4/bdYmi8h7b3HRoxb9QZ0milpWzt1w7SAivQu4RhmFywnTGYP8I6kDMUVtK
	ztIGj7tTxxAnefDcnpcbNO1D3j+xftJXqB77O+tJLwX0Iki1H2X2KjK6SgWIifWsBruPtKsOWEZ
	tkgBaxCcMnmDxi30A+UyWCgo0n6KIq0MTiNYqfBk56zZbS4cOcBwAn+K9IFTPmYCq0OrvQ20az/
	CrLb3NK9UclU6+rRNGjIesKQc2zavUAfcpTqpXI5nuHJQblWQwsAerv5IhIYWqoDV5iAto7Miho
	S3JQC78zlAq36zXEDQ+P8J5/I/iAUZXAcsXgndGNZQBWHWXw8D3z1BJ/KKH5FCXTuqbptoJzXYo
	J5kxjKgdt88/w0L3ruu00JHiV9MDIOiqfrMHSeq6ATcoUs8juy3XTeL2RrBaYWcweUu0sNg8Thm
	v11yTa717lryBANNImUWZWKs6srCupURHkEWdY9/K44yg5ZrmxPbU25UDVKDI2es2bxXD95CFNq
	FtC47s6TVRQvMH4S5Vp7y4SwGU8+3LvWGC0Ms1tB4wKtF27EwJgCtyqR/mSwM5j0UG8YD1I9Cmb
	krsUskIxty5rB8RI6YbFeXDh3PagxGXAxssHBgPtKJ2kO9ck+xz+T7AxwFWNi4/ffppA02oI19H
	vWZqarOYvuTV1AcqoiXjoSda7CZzq4yNGjyVy1jbKn6vSL3/MpP0/oEjMTfblztredhkligZB3h
	1GVPcxT30fu0hsqDQdlAjgezIpEcRHODVe/cvmwG40qf7V5PUlsUEGnQyec600GzLYUTQwSPmaj
	X+Izgs32c6BYsUq/7wcK3yGEJoiH4nzjxv6ylHZOqA4=
X-Received: by 2002:a05:6402:2744:b0:6bb:a807:c915 with SMTP id 4fb4d7f45d1cf-6bcc0c58943mr4080584a12.9.1796545905714;
        Sun, 06 Dec 2026 00:31:45 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54affbb4.dip0.t-ipconnect.de. [84.175.251.180])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbc00924asm2483793a12.31.2026.12.06.00.31.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 00:31:45 -0800 (PST)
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
Subject: [PATCH net v2 2/2] net: dsa: tag_8021q: clear the context when dsa_tag_8021q_register() fails
Date: Sun,  6 Dec 2026 09:31:39 +0100
Message-ID: <20261206083139.1730290-3-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206083139.1730290-1-julius@bairaktaris.de>
References: <20261206083139.1730290-1-julius@bairaktaris.de>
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
leaves nothing behind, since dsa_switch_tag_8021q_vlan_add() undoes its
partial work. Free what is still in ctx->vlans: entries the rollback
could not delete, because a deletion failed on this switch or the
notification stopped at an earlier one.

Fixes: c64b9c05045a ("net: dsa: tag_8021q: add proper cross-chip notifier support")
Fixes: e095493091e8 ("net: dsa: tag_8021q: avoid leaking ctx on dsa_tag_8021q_register() error path")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2:
- The failing port's own partial add is undone by patch 1. The purge
  in err_free stays for entries the rollback could not delete, and
  its comment says so (Sashiko, Willem de Bruijn).
- Name mt7628 among the drivers that set up tag_8021q at probe
  (Sashiko).
- Shorter notes; rebased on net 6902a2bb708.

Reproduced in QEMU (x86_64, KASAN) with dsa_loop given the tag_8021q
ops, a change_tag_protocol that registers tag_8021q, a teardown that
unregisters it while ds->tag_8021q_ctx is set, and a
tag_8021q_vlan_add() that fails for port 2 (test-only): on net
6902a2bb708, writing vsc73xx-8021q to dsa/tagging oopses with a KASAN
general protection fault in dsa_switch_tag_8021q_vlan_del() before the
write returns; with the series the write fails with -EIO and the
following rmmod is clean (one run each).

 net/dsa/tag_8021q.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/net/dsa/tag_8021q.c b/net/dsa/tag_8021q.c
index 78c9fe735e8..e7a4a637ad5 100644
--- a/net/dsa/tag_8021q.c
+++ b/net/dsa/tag_8021q.c
@@ -405,11 +405,17 @@ static int dsa_tag_8021q_setup(struct dsa_switch *ds)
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
@@ -424,6 +430,7 @@ static void dsa_tag_8021q_teardown(struct dsa_switch *ds)
 
 int dsa_tag_8021q_register(struct dsa_switch *ds, __be16 proto)
 {
+	struct dsa_tag_8021q_vlan *v, *n;
 	struct dsa_8021q_context *ctx;
 	int err;
 
@@ -445,6 +452,13 @@ int dsa_tag_8021q_register(struct dsa_switch *ds, __be16 proto)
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

