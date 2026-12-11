Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992508;
	b=uMKPXH9oWpbJ0Lkucf/eW8FYCKbjdVIfS27ZSjd3VnlUHhI7BcEOcqjHnhGkMY4ImNJ5
	 mxflki9UEwm2nBjWvkKG1tWKOc3YQI3UtLjwA2Ju/7FCY+WUeGPhQAOHzmmHu4BPtrOjZ
	 GhpZ62eduAhBITY/Ph/UReDADuhH5gxPq6z5l5B1e1JQACjI2fuWbeukqvhNzj02Hh88k
	 ZF+DnR4FW40XgE4yYyWXfto6ok0TxRS3lhzA7YBX7fPv0l0o1iVPGAz30tV9azmWyucVU
	 PDNmWD/rCFYhlyriXR4ka1KMF7btN5mHbpT93V/H1qQho8C05sBv/zmNpnslKtt8wDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992508;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WJw4yjG0Sh6H1Oz5j8Rjbf4iG4AELEDxBINkm+wMa8Q=;
	b=q6eabIWDcPAeY7Mj7rxoaqmj40ZQP+5xGFb8G2kij/b+kkxngKBHwV0wTjm+8gDMbKMd
	 5Wv1UjvnXjpyYt4BSaY/fG7PaYn6if96p5MWd87rxFMPkMtsxinwbCszDNQAELbR0s8KR
	 3k7qEdI59bPsvED0Ot6RoK9V7/LTXQSNNf9nATWOENar7UKxUPZ/e70tgFmQHk5izqimR
	 Yg3mZHXmcNfSaONA2r55FDWXtk7lzExlJrIGc41l/zOUo+u2OIrPG7Sb6xtrG/+ECfltA
	 s2FtBbodZbINeOno+N7PNGBSlkEo0K+/+eKsJUrCtV46z9J1T4F12Z0KxohF1lb0xpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=MrQ6Wb85;
	arc=none smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A78F7606A6A4
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 12:35:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A78F7606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=MrQ6Wb85
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6bc48670259so765611a12.0
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 04:35:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1796992506; x=1797597306; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WJw4yjG0Sh6H1Oz5j8Rjbf4iG4AELEDxBINkm+wMa8Q=;
        b=MrQ6Wb85QIEPU6AdsobH4EHu1PL9r4vpnhpaoXhyhOV7O4LGZiOGXS6f4kW3GcQeaA
         iu4T3PMqAyQJnfWnPT1Gd+g8mpH9E7oaa62+1+uA6qCjZSODQVXABuMJ1KfIgfgSBAHF
         hmAmqsB05NgF53jXeo7CI+Zi7QijLe8f5RLndEEvl018FEK1roc52VOqjovJO91vgkFG
         x3SoWAMximyU5GiTVtQYL8EX0oHNpVE9jQ/zzQV+LT1mCeqbgh0UERXpf/ZuM6D5YtvX
         DQPXMDWeYNhxXisC7kek7IAJRWYupl8cdG53hd7Wjlg7L5o33BaawohSMLL21EJayC9P
         vveQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796992506; x=1797597306;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WJw4yjG0Sh6H1Oz5j8Rjbf4iG4AELEDxBINkm+wMa8Q=;
        b=W+QE4268hYmJLFRn9HUp8PZk2BAryhRgdjvuT7L8oZ+oUeBXqeWo9MyuS+MMvpOQcK
         /xrOWhULimv8Yf/ceqsM/j3Z0/0kMqRyMtrCaWXIgw2B31XJy8YuxOshy55numPUenQg
         jwZ3yL4ZDxn5bdhwEn1DtARZUlcztEARtcVrlHrYaG/ADpZz6WzYmuNe+qjcjP6Cwj5I
         LCW9n1gUiGC/msCVBZ7xGWaP1HyBpI69qvyskMWiosj9b+2UPjE7lSqDFqJWXAiWd/QA
         d1Xk37Eu1UYDsV55MmLb9HR1Ze/v8oVj58f4nNi5qUrqrF2rn36qetiVgk8lud3yy7SV
         L5kg==
X-Forwarded-Encrypted: i=1; AL+hErGzNhNL5nOSCzmUZM9ohCHiRvGf+waFsZph2gvgtCUehqrYY8aMQU29/LN1k6lvT/QDRKE0cHk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEk4i30vhbxCphEDMz2TfKxMwAE/ycvXGB6UH7WhGlE/WQ02a0k
	9XZzl9OLvGfS4CefHa1g0EOxIym3gH9wfmU1qzwgOCMNwTU7duwAQ0/V7s3GBVQbM30=
X-Gm-Gg: AZFdTZeHOsr2T4AFDiBhYTfk+7Nk4svsBQJiERQsjLDgQAvNihy9lSgE91GVKDWHYQZ
	KkP4cpPRo6hkd2oZqYIaDpiJkVuInKn99pQCpq9sblHOVybAJW2hkQKGxteNR9jfwzcqWEuscnA
	LI4NwWcsDKz5ZtKR2/8ulgJoVO4MVtazLD2QAoDP9jZpoQa+NtvFFyO8PALfVEXaEKlHm/wAHZu
	LQWAymuGI6Z+T6akyhapPDCTWxXLMEb3ruJp8mJeMWQGzXM+HvEnC0L9Qr8qdnAHPVJONKfTs4N
	ljr5/jrhACPBvdd+ZclrN2rsJNCfhAlDQI+uxudzxfKsVl3yjiXpkOSK8EdeT+pNIgEByMi0xfj
	rfUK0WoB63dNjt8FvisyWaHVAwvGnm4dGxZAC1pKgFdTHQJB3vo8iEJ3E51cRskIkf5E1q7vuYo
	ygBFszn8YkOEJ/WHk8qdzF6MIYA6Su0ZNbPo0ZNetAUN8FGP/G+I2+OhEBIrEgIG15fZ43HwcHi
	NMFT+CKSZAhB8NyWT82ZkHo4bND6jdWg4BLPnzZR3btcsz3Ws5V/kdE1YAEwasCMc/NRfgmtdI2
	SNSAOBfyfShkT5Ue2j2ZpCiNJxgOlfHjv0rig3yng6d7syEJbTk=
X-Received: by 2002:a05:6402:11d0:b0:6ba:2b11:9e21 with SMTP id 4fb4d7f45d1cf-6c16cc96364mr1556755a12.23.1796992506110;
        Fri, 11 Dec 2026 04:35:06 -0800 (PST)
Received: from localhost (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4e3418b1e65sm5465303f8f.17.2026.12.11.04.35.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 04:35:05 -0800 (PST)
From: Nikolay Aleksandrov <razor@blackwall.org>
To: bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Mykola Lysenko <mykolal@meta.com>,
	Willem de Bruijn <willemb@google.com>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org,
	Nikolay Aleksandrov <razor@blackwall.org>
Subject: [PATCH bpf-next 06/15] net: declare the XDP attach helpers in dev.h
Date: Fri, 11 Dec 2026 14:30:35 +0200
Message-ID: <20261211123044.4037985-7-razor@blackwall.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211123044.4037985-1-razor@blackwall.org>
References: <20261211123044.4037985-1-razor@blackwall.org>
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

The XDP multi link code added next lives in its own file under net/core
and needs the XDP attach helpers of dev.c. Make dev_xdp_mode(),
dev_xdp_bpf_op(), dev_xdp_link(), dev_xdp_prog(), dev_xdp_validate(),
dev_xdp_install() and dev_xdp_check_upper() non-static and declare them
in net/core/dev.h next to dev_change_xdp_fd().

Netlink attach, BPF_XDP link detach and BPF_XDP link update each look
up the driver callback and install the single program of the mode,
called the legacy program once multi links exist. Fold that into
dev_xdp_replace_legacy(), so a later patch can route the legacy program
in one place. Detach and update used the callback without a NULL check
before; a BPF_XDP link only exists in a mode the device supports, so
the check added there never triggers.

No functional change.

Signed-off-by: Nikolay Aleksandrov <razor@blackwall.org>
---
 net/core/dev.c | 60 ++++++++++++++++++++++++++------------------------
 net/core/dev.h | 12 ++++++++++
 2 files changed, 43 insertions(+), 29 deletions(-)

diff --git a/net/core/dev.c b/net/core/dev.c
index 237c6c9fa477..1b208b408506 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -10483,7 +10483,7 @@ struct bpf_xdp_link {
 	int flags;
 };
 
-static enum bpf_xdp_mode dev_xdp_mode(struct net_device *dev, u32 flags)
+enum bpf_xdp_mode dev_xdp_mode(struct net_device *dev, u32 flags)
 {
 	if (flags & XDP_FLAGS_HW_MODE)
 		return XDP_MODE_HW;
@@ -10494,7 +10494,7 @@ static enum bpf_xdp_mode dev_xdp_mode(struct net_device *dev, u32 flags)
 	return dev->netdev_ops->ndo_bpf ? XDP_MODE_DRV : XDP_MODE_SKB;
 }
 
-static bpf_op_t dev_xdp_bpf_op(struct net_device *dev, enum bpf_xdp_mode mode)
+bpf_op_t dev_xdp_bpf_op(struct net_device *dev, enum bpf_xdp_mode mode)
 {
 	switch (mode) {
 	case XDP_MODE_SKB:
@@ -10507,14 +10507,13 @@ static bpf_op_t dev_xdp_bpf_op(struct net_device *dev, enum bpf_xdp_mode mode)
 	}
 }
 
-static struct bpf_xdp_link *dev_xdp_link(struct net_device *dev,
-					 enum bpf_xdp_mode mode)
+struct bpf_xdp_link *dev_xdp_link(struct net_device *dev,
+				  enum bpf_xdp_mode mode)
 {
 	return dev->xdp_state[mode].link;
 }
 
-static struct bpf_prog *dev_xdp_prog(struct net_device *dev,
-				     enum bpf_xdp_mode mode)
+struct bpf_prog *dev_xdp_prog(struct net_device *dev, enum bpf_xdp_mode mode)
 {
 	struct bpf_xdp_link *link = dev_xdp_link(dev, mode);
 
@@ -10607,9 +10606,8 @@ static void dev_xdp_set_prog(struct net_device *dev, enum bpf_xdp_mode mode,
 	dev->xdp_state[mode].prog = prog;
 }
 
-static int dev_xdp_validate(struct net_device *dev, enum bpf_xdp_mode mode,
-			    struct netlink_ext_ack *extack,
-			    struct bpf_prog *prog)
+int dev_xdp_validate(struct net_device *dev, enum bpf_xdp_mode mode,
+		     struct netlink_ext_ack *extack, struct bpf_prog *prog)
 {
 	netdev_assert_locked_ops_compat(dev);
 
@@ -10658,9 +10656,9 @@ static int dev_xdp_validate(struct net_device *dev, enum bpf_xdp_mode mode,
 	return 0;
 }
 
-static int dev_xdp_install(struct net_device *dev, enum bpf_xdp_mode mode,
-			   bpf_op_t bpf_op, struct netlink_ext_ack *extack,
-			   u32 flags, struct bpf_prog *prog)
+int dev_xdp_install(struct net_device *dev, enum bpf_xdp_mode mode,
+		    bpf_op_t bpf_op, struct netlink_ext_ack *extack,
+		    u32 flags, struct bpf_prog *prog)
 {
 	struct bpf_prog *old = dev_xdp_installed(dev, mode);
 	struct netdev_bpf xdp;
@@ -10728,8 +10726,7 @@ static void dev_xdp_uninstall(struct net_device *dev)
 	}
 }
 
-static int dev_xdp_check_upper(struct net_device *dev,
-			       struct netlink_ext_ack *extack)
+int dev_xdp_check_upper(struct net_device *dev, struct netlink_ext_ack *extack)
 {
 	struct net_device *upper;
 	struct list_head *iter;
@@ -10744,6 +10741,21 @@ static int dev_xdp_check_upper(struct net_device *dev,
 	return 0;
 }
 
+static int dev_xdp_replace_legacy(struct net_device *dev,
+				  enum bpf_xdp_mode mode,
+				  struct netlink_ext_ack *extack, u32 flags,
+				  struct bpf_prog *prog)
+{
+	bpf_op_t bpf_op;
+
+	bpf_op = dev_xdp_bpf_op(dev, mode);
+	if (!bpf_op) {
+		NL_SET_ERR_MSG(extack, "Underlying driver does not support XDP in native mode");
+		return -EOPNOTSUPP;
+	}
+	return dev_xdp_install(dev, mode, bpf_op, extack, flags, prog);
+}
+
 static int dev_xdp_attach(struct net_device *dev, struct netlink_ext_ack *extack,
 			  struct bpf_xdp_link *link, struct bpf_prog *new_prog,
 			  struct bpf_prog *old_prog, u32 flags)
@@ -10751,7 +10763,6 @@ static int dev_xdp_attach(struct net_device *dev, struct netlink_ext_ack *extack
 	unsigned int num_modes = hweight32(flags & XDP_FLAGS_MODES);
 	struct bpf_prog *cur_prog;
 	enum bpf_xdp_mode mode;
-	bpf_op_t bpf_op;
 	int err;
 
 	ASSERT_RTNL();
@@ -10816,13 +10827,8 @@ static int dev_xdp_attach(struct net_device *dev, struct netlink_ext_ack *extack
 
 	/* don't call drivers if the effective program didn't change */
 	if (new_prog != cur_prog) {
-		bpf_op = dev_xdp_bpf_op(dev, mode);
-		if (!bpf_op) {
-			NL_SET_ERR_MSG(extack, "Underlying driver does not support XDP in native mode");
-			return -EOPNOTSUPP;
-		}
-
-		err = dev_xdp_install(dev, mode, bpf_op, extack, flags, new_prog);
+		err = dev_xdp_replace_legacy(dev, mode, extack, flags,
+					     new_prog);
 		if (err)
 			return err;
 	}
@@ -10849,7 +10855,6 @@ static int dev_xdp_detach_link(struct net_device *dev,
 			       struct bpf_xdp_link *link)
 {
 	enum bpf_xdp_mode mode;
-	bpf_op_t bpf_op;
 
 	ASSERT_RTNL();
 
@@ -10857,8 +10862,7 @@ static int dev_xdp_detach_link(struct net_device *dev,
 	if (dev_xdp_link(dev, mode) != link)
 		return -EINVAL;
 
-	bpf_op = dev_xdp_bpf_op(dev, mode);
-	WARN_ON(dev_xdp_install(dev, mode, bpf_op, NULL, 0, NULL));
+	WARN_ON(dev_xdp_replace_legacy(dev, mode, NULL, 0, NULL));
 	dev_xdp_set_link(dev, mode, NULL);
 	return 0;
 }
@@ -10929,7 +10933,6 @@ static int bpf_xdp_link_update(struct bpf_link *link, struct bpf_prog *new_prog,
 {
 	struct bpf_xdp_link *xdp_link = container_of(link, struct bpf_xdp_link, link);
 	enum bpf_xdp_mode mode;
-	bpf_op_t bpf_op;
 	int err = 0;
 
 	rtnl_lock();
@@ -10959,9 +10962,8 @@ static int bpf_xdp_link_update(struct bpf_link *link, struct bpf_prog *new_prog,
 
 	netdev_lock_ops(xdp_link->dev);
 	mode = dev_xdp_mode(xdp_link->dev, xdp_link->flags);
-	bpf_op = dev_xdp_bpf_op(xdp_link->dev, mode);
-	err = dev_xdp_install(xdp_link->dev, mode, bpf_op, NULL,
-			      xdp_link->flags, new_prog);
+	err = dev_xdp_replace_legacy(xdp_link->dev, mode, NULL,
+				     xdp_link->flags, new_prog);
 	if (!err)
 		old_prog = xchg(&link->prog, new_prog);
 	netdev_unlock_ops(xdp_link->dev);
diff --git a/net/core/dev.h b/net/core/dev.h
index 4e9e8cd15697..26910aef24f2 100644
--- a/net/core/dev.h
+++ b/net/core/dev.h
@@ -165,6 +165,18 @@ void netdev_change_proto_down_reason_locked(struct net_device *dev,
 typedef int (*bpf_op_t)(struct net_device *dev, struct netdev_bpf *bpf);
 int dev_change_xdp_fd(struct net_device *dev, struct netlink_ext_ack *extack,
 		      int fd, int expected_fd, u32 flags);
+enum bpf_xdp_mode dev_xdp_mode(struct net_device *dev, u32 flags);
+bpf_op_t dev_xdp_bpf_op(struct net_device *dev, enum bpf_xdp_mode mode);
+struct bpf_xdp_link *dev_xdp_link(struct net_device *dev,
+				  enum bpf_xdp_mode mode);
+struct bpf_prog *dev_xdp_prog(struct net_device *dev, enum bpf_xdp_mode mode);
+int dev_xdp_validate(struct net_device *dev, enum bpf_xdp_mode mode,
+		     struct netlink_ext_ack *extack, struct bpf_prog *prog);
+int dev_xdp_install(struct net_device *dev, enum bpf_xdp_mode mode,
+		    bpf_op_t bpf_op, struct netlink_ext_ack *extack,
+		    u32 flags, struct bpf_prog *prog);
+int dev_xdp_check_upper(struct net_device *dev,
+			struct netlink_ext_ack *extack);
 
 int netif_change_tx_queue_len(struct net_device *dev, unsigned long new_len);
 int dev_change_tx_queue_len(struct net_device *dev, unsigned long new_len);
-- 
2.47.3

