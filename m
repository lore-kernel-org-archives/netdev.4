Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514868;
	b=TOXbEaWU804Q3s/tcsmPUDNnSjEq/TbrCKIdIdU8F/Sn56UWF1nxVfxcYb53tiyTNZCC
	 95KW6hOpEWhZOJ/S6kwFD2n63WZfrQA9ELpcPcVFmIxjkBQF/aoWjLsNjkyV7DNDUmsjC
	 t4BDoMlINutLZePC4Nbft/moVIirS5Q1HCdwXJbALVthA54Jmc+b2XobZeEFGfo8BAMiV
	 b+RpABdALyEZ2zgF8EP2/ere8RoztAyAqQq36USRDq0nbBhq0eFgzhL4/ZJfwUA+hbR/9
	 p72TWNbp/YrbVxEXSK2/REG9kR9SSwEK2p4REkLxdJtbXiXdufWYNvfaXnJsAEeWnXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514868;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=o+3JUE68loHoCVGCdQtdQM8jUsIH8JAjVE2gH2XPEoM=;
	b=cv0VRZbKB0Mz4ZRtEdvQWe7BcGTNC9ay0F7jbpcYNRlgcHfwhTOmmSidOrV9SZ1bsZwo
	 S6aUhgWKWDIBdhqGc3/vIRF3XIqKSIJbpIa0lRpr89OhwD/hMpXebcI/pABtMrDqcxVcW
	 9Ybf8FFyMDJSJF3PO0cMVNa4BG/zaEe5qL2x8i7HsXlHvJjSmmt5s1uqqISvFt3Vjt/bK
	 5rPMqGfjyO/rWQR5DdM+UoN62Y25zWc9G77s1b3Qgz7QOGFdXuUVMWQWo5bP4PoAwtNmd
	 gB0N9QqlL1yC2QlzkvKm0P2ZLdeMdKlromE+JSRQy1IM6ItKQuJOizjMzVJ05RpLFUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=L5Pmkb7w;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E81B0606A332
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 13:41:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E81B0606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=L5Pmkb7w
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso370778f8f.2
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 05:41:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797514866; x=1798119666; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o+3JUE68loHoCVGCdQtdQM8jUsIH8JAjVE2gH2XPEoM=;
        b=L5Pmkb7wlmOiQOS5tibU9oOqHvgpMcpBI2mRlcY9M4r4c6UZ/8oTOQ+fTINrBGrvZd
         zz0tCdtr0XzT7MuFtNritMKOZ+5Rb08lZQOd4Om/q5kfFcEj5+PdLgirH04p0vK02/EG
         9Z0GkD4pt8Ru0zo+r6fnL2yc+51uM2Vc6MBprZP9u6897NwZSUUmqxNmOg3OijLCkNE3
         h6D5NAk4vdL0SIlzvbx7DpcCxB6ahWmDvB7EeRpzPEfSTOSR3dXFN7wB6dSehkYg3LIg
         tRSmjRhy0Fbm2J1GEl+Z5JA5DkPiMUGd0aIvwWPYM0JBfEduZxfpsJII2b0EBcr9NHSR
         Vixw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514866; x=1798119666;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=o+3JUE68loHoCVGCdQtdQM8jUsIH8JAjVE2gH2XPEoM=;
        b=qf+9JVnSkGOXmO020u1vBAOTlRFvaTsp8kSfFRG25/W8sZnchKyzeapLbBAQRMYHCS
         oWL7kaCKWAUkD5Ku1/NxVBEpbDGQ+xP6rgjPg4SZ3hZyB0M+8i4RzVqwFfw2/2ONcwNc
         4g2e+2iHXqpbJ3n2llU4QRO8pu1D8jNDwZousyPA6B1DWWZ3kEhuTU2rxsFF4ppoN/kT
         C2eZE0jUjhQQJPPA9Od+zFlFcNEbYgAN2m95bcx8ofc9uK8A0POAmcWhZ3EyMKB89hqr
         ++2+Kr8Xzk679Kb9+gOc49PaWwWgb7Qwo06czbfE/4PvldSTJ18JNUyggRr8VRuh4yZw
         EvyQ==
X-Forwarded-Encrypted: i=1; AL+hErG4Zz5YjcFlgFkcB2I4siiNEmyMB2SPrD2NDmw15aLpIVHddxTjGGau7fPcKYK9v6j33uX+af4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHuT/ja1sdDEjWtY2angBTrmSpan241NVTHLzvvOvhlqNS6ATaf
	jQjQ1hfA7TB2A6px7BzIqU867lUU+VZiULCG3PD+jtbKYIqpu6km5STGhcQOzdwXoZo=
X-Gm-Gg: AZFdTZenje6uE/jqct2vKqtK7HpZgG3/SFbTKmr38jf7H9lR1PJ0y9zHogghNy6vvEM
	1e5T97Q9FoPHjO77tTB2A6NwZb2g1SNTH878WgBu3ZO/BATV9HUY3Dm45ophszx+GJ3pbAO3o2q
	jQK9bSxA6yMxQ+mt6I5trSXHUTXsXqukPuaetdJVv5VQeRQWzS0tcOIAftYuOSqjk42I+24wIHr
	/bbMrRjbpvnMZgL7u0GhbmUgVapZVpzurUVOdiI3TVIrNMVv+conqY4ujj9fOQQe0dnXwn6Xtsz
	VX2TmGs9hD/rFRX2Ka6QUPqptzn7KdLXsB7+550c6xglLbvH4TriidB+sE+8YsXZ3YhNR30XRxE
	ApSSnJCvGKjmFqgeXtcg+gTBXypSLzK75gCQ6QafPVZyrZTErlxseGvX78xgCGkO1YQj/yTwQwZ
	sXc+sZVjFXL9e5rS8aN5JVFL2/FVrET8gOGyMCr71IhnFKazNUX0Q2XZ1v1E2QfE2ltRwIAer4K
	x8oCTyaaOZn5I7cANd5LyNYAXyR+YwuZkxj8nJOkSZYY7TxOYZf1iWtgF6XzOctfEAxtwPkG90w
	C9Ggg59vPCfJSoUj8J6XbfvqOZW+4AHKG1YlhbgXqqVO+DZJRr2P1pfXR9ag2MhpYvMImNW5
X-Received: by 2002:a5d:5f49:0:b0:4ec:124c:4800 with SMTP id ffacd0b85a97d-4ec1b21a29dmr4014023f8f.8.1797514865887;
        Thu, 17 Dec 2026 05:41:05 -0800 (PST)
Received: from localhost (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4ea5b89e7f7sm12912877f8f.9.2026.12.17.05.41.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:41:05 -0800 (PST)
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
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	Nikolay Aleksandrov <razor@blackwall.org>
Subject: [PATCH bpf-next v3 01/12] net: separate XDP program validation from installation
Date: Thu, 17 Dec 2026 15:40:51 +0200
Message-ID: <20261217134102.1002987-2-razor@blackwall.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217134102.1002987-1-razor@blackwall.org>
References: <20261217134102.1002987-1-razor@blackwall.org>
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

XDP multi attachments need to run the device checks on each member
program before the driver is asked to install anything. Let
dev_xdp_install() return after the checks when it is given no driver
callback, and move the upper device check into dev_xdp_check_upper() so
both attachment paths can use it.

No functional change.

Signed-off-by: Nikolay Aleksandrov <razor@blackwall.org>
---
v2:
 - Keep dev_xdp_install in place and let it return after the checks
   when it has no driver callback instead of splitting out
   dev_xdp_validate so the set merges with net-next without
   conflicts
---
 net/core/dev.c | 31 ++++++++++++++++++++++---------
 1 file changed, 22 insertions(+), 9 deletions(-)

diff --git a/net/core/dev.c b/net/core/dev.c
index 31323a94f79c..9802aa831df1 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -10661,6 +10661,9 @@ static int dev_xdp_install(struct net_device *dev, enum bpf_xdp_mode mode,
 		return -EBUSY;
 	}
 
+	if (!bpf_op)
+		return 0;
+
 	memset(&xdp, 0, sizeof(xdp));
 	xdp.command = mode == XDP_MODE_HW ? XDP_SETUP_PROG_HW : XDP_SETUP_PROG;
 	xdp.extack = extack;
@@ -10719,14 +10722,28 @@ static void dev_xdp_uninstall(struct net_device *dev)
 	}
 }
 
+static int dev_xdp_check_upper(struct net_device *dev,
+			       struct netlink_ext_ack *extack)
+{
+	struct net_device *upper;
+	struct list_head *iter;
+
+	/* don't allow if an upper device already has a program */
+	netdev_for_each_upper_dev_rcu(dev, upper, iter) {
+		if (dev_xdp_prog_count(upper) > 0) {
+			NL_SET_ERR_MSG(extack, "Cannot attach when an upper device already has a program");
+			return -EEXIST;
+		}
+	}
+	return 0;
+}
+
 static int dev_xdp_attach(struct net_device *dev, struct netlink_ext_ack *extack,
 			  struct bpf_xdp_link *link, struct bpf_prog *new_prog,
 			  struct bpf_prog *old_prog, u32 flags)
 {
 	unsigned int num_modes = hweight32(flags & XDP_FLAGS_MODES);
 	struct bpf_prog *cur_prog;
-	struct net_device *upper;
-	struct list_head *iter;
 	enum bpf_xdp_mode mode;
 	bpf_op_t bpf_op;
 	int err;
@@ -10765,13 +10782,9 @@ static int dev_xdp_attach(struct net_device *dev, struct netlink_ext_ack *extack
 		return -EBUSY;
 	}
 
-	/* don't allow if an upper device already has a program */
-	netdev_for_each_upper_dev_rcu(dev, upper, iter) {
-		if (dev_xdp_prog_count(upper) > 0) {
-			NL_SET_ERR_MSG(extack, "Cannot attach when an upper device already has a program");
-			return -EEXIST;
-		}
-	}
+	err = dev_xdp_check_upper(dev, extack);
+	if (err)
+		return err;
 
 	cur_prog = dev_xdp_prog(dev, mode);
 	/* can't replace attached prog with link */
-- 
2.47.3

