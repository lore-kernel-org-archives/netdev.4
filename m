Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796551516;
	b=p7ZxgqGbApqBcTpOJuEe6dpRz8ocsjXxGgqw/wDRENtqp2j1c/cwtCdHM4ZeHCfnCRsD
	 yd6gIhS/8lRZZAnkSBgoyYXfI5ooGUmVaQtQ4MGZX4TAll+BUnPPwyQ64EuP9KO8HGOX9
	 dtXq6OsX5tnoNIBZJemqtXKXaKVy+1MIWDzlIHxNUVEQ0CjfSTgQIkWROYWk33IEwvU1j
	 8M3jn2opMZyuFaL29VcD8Ks+o+p7zXmD+yRkGSt5oSU46V4z540fBDLZicLl+gnCOnMQm
	 wah21uZ2ccyUII7kiv4AHDcMFYR1Ae7h8+bYa43+mJYvAPsbtPVXGXmefLxxQ26Y0Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796551516;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=inEaElOtlxbDQw/+aq92J9mqR6TJOL09+qrBV1Pw5wo=;
	b=ocenHSl7rsgLH3oSxtzLnQrLoH6Mv3pzAgzotLTvVQFj2y8UDQAQaNGkEx5zXRIVWYGf
	 kY6vmg2wjdl8g0c8P/sYSL2EXnL9oCMshLZ95SPqDVszpXDIUjEXTiq3JrcMAw5AOTaPO
	 /qdNkLFUVMd5F1OZbaRzO3oLzcgG5PxEYq+1dUFsndU0RpYrvy2WKfvfUwoZ7kJZwGF2W
	 SfMmOH+XwPSlmYbeKTACR/6ASiBz8FqIuL7SpA8t2QdsqOvcxZbkMVfu8qHv/snYjzy0z
	 5U4jhxZnUlMxmNVxI9R8D7EV8on1b4KdzsZVrbmU7LoD9+DZ6Vi/nheRpPt1Gcj00qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=XlqxNSHz;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10273606A6BF
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 10:05:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10273606A6BF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=XlqxNSHz
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c4d28f75d62so383703966b.0
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 02:05:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796551514; x=1797156314; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=inEaElOtlxbDQw/+aq92J9mqR6TJOL09+qrBV1Pw5wo=;
        b=XlqxNSHzDIz22jeKhYhyj+s99oPQ0mHipV1y5AIDolFFu1qpHHnUuwzVfGD48xP5+E
         qLa9jwACfzOcN+nok7sux9EXoemMGN0k3JURcDpMZb3AkW14o9oNmF0etl6g1Jl+KR45
         b3+DnRPNPVFsa/N3AGgyisa4tMlqDK5B8QLtHsg23UJtxaovhmVkWJe4zW088uOzLvSE
         XGLYGxiPnMXPXfSA2JeAqBWNtsMFCq0BxqfGd3isNy6aiP+JfuNEiDVL5RjaDnRpbM+Z
         ATObcEZAfV120gg4LkFe4wNMrgkc/pwwa7/lLJNfic3fGM5bkMBJFfhWgORZJhTV3xqY
         /aFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796551514; x=1797156314;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=inEaElOtlxbDQw/+aq92J9mqR6TJOL09+qrBV1Pw5wo=;
        b=mAlmVgMZ0SpEKPqkAhHqZ3MidFZFkxVGW3QGzIo1WWjgmhsL2ypXTXF54x4kWyzoBf
         KSY3T6GGfkn7SfvNJSZ/0JNqvFvrMWi22pybvHDzOdWaTh653zFz/AbkU+NyiLraX2qm
         lbaRFg8XtDXU/m2yaL5IYPVyhej0JXQBcr68JXAFpBrm29CwA168db+CtaaGVak1rSd5
         jneVFI4G/ykaIEWBU1ksTjuh9QXGU02Sl++83+XjR9/1imkaifjajGoIWQ0MLi0hRQ9+
         nkq4SpZteOj9E7z6BJJaB6wcrW6Z0syJX7t2Ugz9BWj7YCSY99aM3qaQhPhZrWI6BusV
         J/hQ==
X-Forwarded-Encrypted: i=1; AL+hErHPnVG8iDAJuDMhhR0naX2r3WzlvXgzwVVwsYBveOWgv+AkT8BHLQGXy+pFoyofewgS0CZceYw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/9Off52SkPy9nYYnM/ZNsDM0zUeUT063Vuiur7vZtoSkl9FCi0
	vi+SU8ERhgrDtjVNJTiQiKs5HRK7mvUrG1q5wdmEtHBD7vKpqRJWXrRN7LPIVIRZJA==
X-Gm-Gg: AZFdTZcxBb4W88Lu/0f5iY8syLcON+OdARpfcZ+5MWaA+OIkbKhkvqRYJxKMDKudRjc
	qAFvDLXaFlHmljHqFQCEKaCBMfiz3nmArGDjHEwx9c+YIH6nvpOyeMirLLv4rYGBDMbbBgm/OXD
	hTS+nFifnhhvyH+ED3rVypCMm9fDU8FtTkFO++oULX0rGm6znmpdQ1iMzAgDL5nMzRe5WHZIl/n
	2x6p9Y+V9C9mfrvyR/c2Gh280jL5tqsGlZA+scZtv32HT8Lsdylh+VcTQCrTjujvag6u6/JzHWi
	IhyDwTvCDwEQFhmcvDQhsO/Y7ptpkgYhM/96lzptjQBKf4EuxQaXWHH9q/JWypJzz1C4K52Xq74
	Zu8Q6IUFXe/LcDdKy4wTERVN6cFJI5w9qxJ9yLQ0I4D7G5HA24UupBxt6ct9OJQpReTYtlji3c4
	MxG45C0FtQQRoTKXEDyJPpf10nLaiuy5Q1hyEPvZe/VoJy0Ot0kbNmZMfW4FOMG84quwKfPEuK6
	KfkGvUpD2Lu6gBk1/k47zAsAd6XCFP2IEG4agX2hqxecewkj++7fju63iFltbmVERkBcXqDgKKF
	E9y68cfd9+TAsE4Oa5lYvaYvSeXSlaQYeTIhEItd43Wq69QPoegr9a05+pWJwzPlO0NQ4sOcY+u
	t5Tg17mqJHa2HF8pAmlEMkBrY9kJTuAFBQPNkmQ49WgVKMZDw34dS8U9pHImLGrTUTFfZONco8D
	TReHQzb90QDmC8QmyIQM5+EMdkBazT+a2jpS8rUVub8nZb4CBMd+FuUYaahpjHrGP+AtwnHrPTY
	XFeAs9z0bgdZ5hVGVdkS8+bXjpHlaef84dHeV7YVbt5+NZbJFhXurw2PoV1aIvjGLPBSHaifyXg
	3QmBieOFvh2lIpgELe2nlJUJW5WnW37durGjqV4ZLbY=
X-Received: by 2002:a17:906:794f:b0:c31:c767:adfb with SMTP id a640c23a62f3a-c526185c34fmr434743666b.0.1796551514413;
        Sun, 06 Dec 2026 02:05:14 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54affa7c.dip0.t-ipconnect.de. [84.175.250.124])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2baac1sm329371166b.1.2026.12.06.02.05.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 02:05:14 -0800 (PST)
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
	=?UTF-8?q?Alvin=20=C5=A0ipraga?= <alvin.sipraga@analog.com>,
	Stanislav Fomichev <sdf.kernel@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Florian Fainelli <f.fainelli@gmail.com>,
	Pawel Dembicki <paweldembicki@gmail.com>,
	Tobias Waldekranz <tobias@waldekranz.com>,
	Daniel Golle <daniel@makrotopia.org>,
	Russell King <linux@armlinux.org.uk>,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2 7/7] net: dsa: change the tree, port and notifier lists under rtnl_lock()
Date: Sun,  6 Dec 2026 11:05:04 +0100
Message-ID: <20261206100504.1409651-8-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206100504.1409651-1-julius@bairaktaris.de>
References: <20261206100504.1409651-1-julius@bairaktaris.de>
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

dsa_broadcast(), dsa_bridge_num_find() and dsa_bridge_mtu_normalization()
walk dsa_tree_list and the port lists of all trees under rtnl_lock()
only, on bridge join and leave and on an MTU change of a bridged port,
and dsa_broadcast() calls into the notifier chain of every tree. Trees,
ports and switch notifiers are added and removed under dsa2_mutex only:
when the switch of one tree is unbound, dsa_switch_teardown() takes its
notifier off the chain, dsa_switch_release_ports() frees its ports and
dsa_tree_free() its tree, while a port of another tree joining or
leaving a bridge walks them. A broadcast that reached the switch's
notifier just before it was taken off can then still run in
dsa_switch_event() when the driver frees the switch.

Add and remove trees, ports and switch notifiers with rtnl_lock() held
as well, inside dsa2_mutex, which dsa_tree_setup_conduit(),
dsa_tree_teardown_conduit() and dsa_switch_shutdown() already take
before rtnl_lock(). No path takes dsa2_mutex with rtnl_lock() held.

Fixes: f66a6a69f97a ("net: dsa: permit cross-chip bridging between all trees in the system")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: new. Sashiko and Willem de Bruijn pointed out on v1 6/6 that the
lists are walked under rtnl_lock() and changed under dsa2_mutex only;
the switch notifiers that dsa_broadcast() calls are covered as well.
 net/dsa/dsa.c    | 13 +++++++++++++
 net/dsa/switch.c | 11 ++++++++++-
 2 files changed, 23 insertions(+), 1 deletion(-)

diff --git a/net/dsa/dsa.c b/net/dsa/dsa.c
index c11d983d9721..330799667f15 100644
--- a/net/dsa/dsa.c
+++ b/net/dsa/dsa.c
@@ -33,6 +33,11 @@
 #define DSA_MAX_NUM_OFFLOADING_BRIDGES		BITS_PER_LONG
 
 static DEFINE_MUTEX(dsa2_mutex);
+
+/* Trees are added to and removed from dsa_tree_list, ports to and from
+ * dst->ports and switch notifiers to and from dst->nh, with both dsa2_mutex
+ * and rtnl_lock() held, so either lock is enough to walk them.
+ */
 LIST_HEAD(dsa_tree_list);
 
 static struct workqueue_struct *dsa_owq;
@@ -234,7 +239,9 @@ static struct dsa_switch_tree *dsa_tree_alloc(int index)
 	INIT_LIST_HEAD(&dst->ports);
 
 	INIT_LIST_HEAD(&dst->list);
+	rtnl_lock();
 	list_add_tail(&dst->list, &dsa_tree_list);
+	rtnl_unlock();
 
 	kref_init(&dst->refcount);
 
@@ -245,7 +252,9 @@ static void dsa_tree_free(struct dsa_switch_tree *dst)
 {
 	if (dst->tag_ops)
 		dsa_tag_driver_put(dst->tag_ops);
+	rtnl_lock();
 	list_del(&dst->list);
+	rtnl_unlock();
 	kfree(dst);
 }
 
@@ -1115,7 +1124,9 @@ static struct dsa_port *dsa_port_touch(struct dsa_switch *ds, int index)
 	INIT_LIST_HEAD(&dp->mdbs);
 	INIT_LIST_HEAD(&dp->vlans); /* also initializes &dp->user_vlans */
 	INIT_LIST_HEAD(&dp->list);
+	rtnl_lock();
 	list_add_tail(&dp->list, &dst->ports);
+	rtnl_unlock();
 
 	return dp;
 }
@@ -1535,7 +1546,9 @@ static void dsa_switch_release_ports(struct dsa_switch *ds)
 			kfree(v);
 		}
 
+		rtnl_lock();
 		list_del(&dp->list);
+		rtnl_unlock();
 		kfree(dp);
 	}
 }
diff --git a/net/dsa/switch.c b/net/dsa/switch.c
index a670a04edb72..d1230354dd08 100644
--- a/net/dsa/switch.c
+++ b/net/dsa/switch.c
@@ -1119,16 +1119,25 @@ int dsa_broadcast(unsigned long e, void *v)
 
 int dsa_switch_register_notifier(struct dsa_switch *ds)
 {
+	int err;
+
 	ds->nb.notifier_call = dsa_switch_event;
 
-	return raw_notifier_chain_register(&ds->dst->nh, &ds->nb);
+	/* dsa_broadcast() walks the chains of all trees under rtnl_lock() */
+	rtnl_lock();
+	err = raw_notifier_chain_register(&ds->dst->nh, &ds->nb);
+	rtnl_unlock();
+
+	return err;
 }
 
 void dsa_switch_unregister_notifier(struct dsa_switch *ds)
 {
 	int err;
 
+	rtnl_lock();
 	err = raw_notifier_chain_unregister(&ds->dst->nh, &ds->nb);
+	rtnl_unlock();
 	if (err)
 		dev_err(ds->dev, "failed to unregister notifier (%d)\n", err);
 }
-- 
2.53.0

