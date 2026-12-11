Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992502;
	b=WvCPLSVe0MJFHR++Vm7OtyrtN0ngsRC9DDS41EUHQfWTwNa9hPfr7kjQy1imbVqalW2u
	 fnhzyQZazZEFG0i69uocQnL8sSB+BNs19M8nrzGyblYHni3gusAldlF1+2cTpBRHhxdZF
	 zr4Peou+AuczZa92RgHML9UpHDOWl+mOdqAgfxUXjF1l7xJp3htwbpEjDOGGqwOnG3/F0
	 +SH2JwZPL/AEj1XB5O6ojmxD0fpdoxKXfrUgk7bJiXzpZDJbiGrcRIKSD5Ce5Wq5gnNue
	 exmiSHH/fM6h7lyvcbQ0qcLIxW2uD1NbPrQ4PjApg8fuEuLUXmPpqUf6NYHjuUXBAiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992502;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WUHAnA0gAvKXYfWP90/LlqHxzUcO5kSdCeWrBgOLLt8=;
	b=j6hjekihA2RW1Z64ofRbFddhyvJZeQ7ecVDizTPC2R5VY3SFlNz1rURG+bM9RPQ3Ghxe
	 bZ0fdWZCMQUECFmo2PF3sfQ3eIYh8QjBoVuFDEHO34iO0+Sz0LVh4IUKkJVsmZjwI2vfV
	 eRv8f3q66I0ieTsiuZHuXu+Y7gK4Yulpi1Q+N9U+p2ponzGr7J7fzeTZ9EBZaP1RUUlCu
	 47Fc3o+0EBM9OVjjWhsS/j9wGXqUQDCH18VSw9dOw0ECYVMUaItSZPJxGMdRE6u/FjrrT
	 UeZlEMrAWUy9yw3TNqbLhK0h2c7SmMDG3yYMrwfJ4PsMchP09LezrbpZvOrTlGPivJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=NuLMbUri;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA46B606A339
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 12:35:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA46B606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=NuLMbUri
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c505b2e1cb9so136897966b.2
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 04:35:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1796992500; x=1797597300; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WUHAnA0gAvKXYfWP90/LlqHxzUcO5kSdCeWrBgOLLt8=;
        b=NuLMbUriyJ2hD+QOkG6XTw/+82tPFJ8iJbw53ALs0uTT2Ew2z1YjHupr+dSAs+6yFB
         /+Ed54SSV1L8rgqZXXiIE2VKW0XIqqlFL/rUKDAMRoCSNHZHx8LCW8mOkDB0vfFT7Nz7
         MY+w2zF4hgH1/bJwwI44zncwC0934BeEeXhmTQo7bICb4xi+J2HiHqfp6qB8YKVlFupH
         aYM4ynJzhH7QDx4fyX3moSpJTAzk9ZJaFcHsJRnyhKWVW2BQXIP8CxtnWAT315EyQHmY
         +gtxiCDMt73iqh7qo0AIh25PwMK0G/UnkX6zQnKtu+wb30Th0E0tM3+8UgtEwcSOWWAI
         +jNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796992500; x=1797597300;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WUHAnA0gAvKXYfWP90/LlqHxzUcO5kSdCeWrBgOLLt8=;
        b=ZgLI3d8ssugtTUrCQlAOV3A7+sdQLT9pyihNLqljldYXy8iIBDyfN1xsOU3akF3qgj
         QCWsrNvzypnatW4UjP21Sg7MNqHnaVU3AxChnUVqcbRBSqM6GlNsePg83WcEoTH14SLx
         byh4q2i+s+dONd1mPpoL6ptYORMR7oj7ysD279h7UsO9+2pFbtkg8aru4VdCtVFfesBq
         tH4Pm7VMIx6+msFr3BvvBOEQU9LB1TiH3Jzzx52xgCIIBzFlQL2ZipR1Q0iiEv5JNkaz
         0hjoGA+o0rmcIZSmJXICU5GIVES/08ekpvJC/39OkFAvs5PbmRONrwsP/p2d+qm7dzPa
         B2AQ==
X-Forwarded-Encrypted: i=1; AL+hErHoK8aOeWRsfeeCa9TKCpoYVq2rp7KymMAMd/wzVH6ORmYyBznpbyBaIbF5p4T9fn3T3b3Iu8g=@vger.kernel.org
X-Gm-Message-State: APuU4Z/RDuyjCjT9BgCdMo/7VNFBRbkELPRlPC8KXSoRC5x56VHiTA9C
	qjunDz++CaOZ6iDFZm0VOwfhtG0bGV3RBpLvAFIAZxktqq/OjjZTFnuy+Zcs0Fa/m1Y=
X-Gm-Gg: AZFdTZe+4hIS0Ab9kA8ZmdHJ4F6M5iEblNTttWQH+wJQQaKsS/X/vOPxVqe8ap21piJ
	3jFdJ2GCWuprlk8eqTroXs9WCTBx6pKxn60Aiz+7RErQVi8x5XFxuZAkpLY+A6aCNsWLvU0hKi0
	RMBgLQ+s5M/ehfTu5BYMyCq8duFJFeiPBk4Vk8hYZQAzdcRTlpFjN11XTgbm3soySMb8DevPv+s
	jF1hi8bMbT6jCc06z6P8fjMFwK5XXPvSNKK9xVRkIUYHwlCnVaZYAHSuKyfivN/hZ1X2ratFhen
	IA4V42J2qh1Gjap7Fb5WCa26KLVqvwMr8tXaszaDx5pVwRZwzeI2E6PH21QkuFSiQt3yO0WqHPh
	DwGMA27JeGFsKnA1qr4JzdHeFaeksXWhoWZnp1e0LPYWtWl0XB4ZG0ZMRejOAqcAtP4UfO8M4L/
	DVvd1eW4ANhOFxocChOu2DQd50W3drRYefrfeUnAdHa/ixvRnu7zGi0lfCZVvUSST0UyLKLcLJO
	tV1D7CSx45/oaL9hHn4LHyInIXGuxjuL9om7ZFhOrwC/V7tEvGEHYJbnODsAufIy5L2eJd8G1Tk
	P7TlQmJjoSim/OUbQNTacTJovPsqKu8PrQH+KJ+FR5MpMvSmoBhEHuttdfyI5O2swyWDHIwA
X-Received: by 2002:a17:907:ea8:b0:c52:594e:f283 with SMTP id a640c23a62f3a-c55d115d4d8mr166535166b.34.1796992499971;
        Fri, 11 Dec 2026 04:34:59 -0800 (PST)
Received: from localhost (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4e3418b1d99sm5400582f8f.11.2026.12.11.04.34.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 04:34:59 -0800 (PST)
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
Subject: [PATCH bpf-next 01/15] net: separate XDP program validation from installation
Date: Fri, 11 Dec 2026 14:30:30 +0200
Message-ID: <20261211123044.4037985-2-razor@blackwall.org>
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

XDP multi attachments need to run the device checks on each member
program before the driver is asked to install anything. Split them out
of dev_xdp_install() into dev_xdp_validate(), and move the upper device
check into dev_xdp_check_upper() so both attachment paths can use it.

No functional change.

Signed-off-by: Nikolay Aleksandrov <razor@blackwall.org>
---
 net/core/dev.c | 51 +++++++++++++++++++++++++++++++++++---------------
 1 file changed, 36 insertions(+), 15 deletions(-)

diff --git a/net/core/dev.c b/net/core/dev.c
index 161f7c14c14a..0f9d7de90e1f 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -10592,13 +10592,10 @@ static void dev_xdp_set_prog(struct net_device *dev, enum bpf_xdp_mode mode,
 	dev->xdp_state[mode].prog = prog;
 }
 
-static int dev_xdp_install(struct net_device *dev, enum bpf_xdp_mode mode,
-			   bpf_op_t bpf_op, struct netlink_ext_ack *extack,
-			   u32 flags, struct bpf_prog *prog)
+static int dev_xdp_validate(struct net_device *dev, enum bpf_xdp_mode mode,
+			    struct netlink_ext_ack *extack,
+			    struct bpf_prog *prog)
 {
-	struct netdev_bpf xdp;
-	int err;
-
 	netdev_assert_locked_ops_compat(dev);
 
 	if (prog) {
@@ -10643,6 +10640,20 @@ static int dev_xdp_install(struct net_device *dev, enum bpf_xdp_mode mode,
 		return -EBUSY;
 	}
 
+	return 0;
+}
+
+static int dev_xdp_install(struct net_device *dev, enum bpf_xdp_mode mode,
+			   bpf_op_t bpf_op, struct netlink_ext_ack *extack,
+			   u32 flags, struct bpf_prog *prog)
+{
+	struct netdev_bpf xdp;
+	int err;
+
+	err = dev_xdp_validate(dev, mode, extack, prog);
+	if (err)
+		return err;
+
 	memset(&xdp, 0, sizeof(xdp));
 	xdp.command = mode == XDP_MODE_HW ? XDP_SETUP_PROG_HW : XDP_SETUP_PROG;
 	xdp.extack = extack;
@@ -10701,14 +10712,28 @@ static void dev_xdp_uninstall(struct net_device *dev)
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
@@ -10747,13 +10772,9 @@ static int dev_xdp_attach(struct net_device *dev, struct netlink_ext_ack *extack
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

