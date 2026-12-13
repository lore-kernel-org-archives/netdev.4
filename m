Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797196423;
	b=WOs3KeLWqMp5yG/zuqxQKUiauVb9ZjAE2kmSU6SzMQk6TV94GS0IoEm05e3PqzM/8AKR
	 QIPWXh/5wiQD7L6nFXzrGxbTPPpvWUOtppyDJPA9MPhh8JBw73VWS7GyhRY8kMyIa1ady
	 Smoa/NTu8w5HPAn6MkkrpwIl0zW2zsdJ9I0QVhpAnFVcCNpogex36+eCsXqy2DTKm6kqh
	 /RLbmwUi3zhm0FRY/16dJTOis9ZoVzwEjjP/pT9GlosMWK8iSBatcNE6AtjoeIb7YPR/B
	 miNe3Fgc6QhRvMVl6GjEGbf69/bWdfmy6E+erOTCfEg9q6/tv2bvGZypFHMYMdj7EUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797196423;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kVDTnJ/gli7ueRM3Bj4WU8rMZBj7ddW9aw59ChyyKLM=;
	b=xPg/i0+hQuuxRggyQgs6z37JrVYBbTeQYoWCdK0JrpUBQwU4FWrS9/CxsYG3scG0YSVu
	 U0iBK44hpLUyJLqg+9lujU42L1NhFmLZmTBMUW3XOG0PMdstuR40VoIo71FAbPWrQdV4h
	 pE+JUmUKeVvKIhSRWnDqxrpJaaw949goljsh3ePo0vfHTr/SntGPDXNQNlgrBFQt3kHtM
	 u66ea87bIHWA8QHEJZEtmUHB0WpFNBx37MRMfHXKqhNix5iF0drTKvpTtMG8B1jYwG+s5
	 jX0R1I7ZH2Tcl0PfkzSXCGbNiZXQfU5AI0l2UAQykEo2US9EwQ7/E+01P0hptTb2olQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=aMRbrQPO;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83372606A32E
	for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 21:13:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83372606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=aMRbrQPO
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc36c77c23so6578475e9.1
        for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 13:13:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797196422; x=1797801222; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kVDTnJ/gli7ueRM3Bj4WU8rMZBj7ddW9aw59ChyyKLM=;
        b=aMRbrQPOkdxKA1QLh4+zYAY+ShVieRQ2vM75bLRj/pAnAmopGBGFEx3EO99v7vnmVp
         gVzySZyxDij+fI6yRRa9z6goUNno7q6egCBlp1mH7pKsStsMtheJrzLi6quLsvYfUxnH
         0xXdfaf0RJXcZz+f8ppEtRo0Hq06StryE9VDtuoe+NMRgQHUlMn6Ylc4pt9Vzn2SmR35
         OCZovZUySH/BlKKEHI0rAN5rDx/MUqdopRK9sA5Yc/3skwYAoUXVxI/u2ikLZE3ymBP4
         126kNxDtQKTNolIbFGoWWx2nCLH7PufgGcdZY96+hIC1xUklwuHyILN0J5WrNeznswjH
         aM6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797196422; x=1797801222;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kVDTnJ/gli7ueRM3Bj4WU8rMZBj7ddW9aw59ChyyKLM=;
        b=b9FXR3fO5Sr0QbN8EJw/jNc9bIwDZxV5+ntwyyQnzQinElZOyhMImDHBOmotQPqz/x
         XAeGEV3TsI+jVH0YKA0pmwyOMS/ocaqEeKLfKhtatWhHX0YMT+Chap0p27dy5uLK1svM
         uXVsJVaGvM4J0UVWCEOnc64EITqK3G83H2rEfCPWhJ42b7NGXToaHNCVpnw1VjjI1JdA
         L0JejcpvlGtpWwT7g1hPK2XxtHXh1VwHSTSRyKj+aAuTBrBHiPjEwvWWy1rb/S9E9/PW
         hiPMT3nDHiEcFy19YBi+K0hp0BSvn3ROqT1EzbiNeVfx8KtMcBFND+TUJ/mRY0gPrWvX
         0G7g==
X-Forwarded-Encrypted: i=1; AL+hErH1tn1zuzaFLstv3wvVruTi6+fvCWr0uLKzzk0t5v709bdz+4KdXDO8lxDHDWXfipu+Ob+57H4=@vger.kernel.org
X-Gm-Message-State: APuU4Z95pK7X7bcuYHKUNq8/vg0glugWL2q3tc6Iu6IGN/TtVXSB33wD
	eVsNdF5FN+zvDVeDg49z1EOAlBg2tqjlKszKrR6+P3YysbUruyjmCNJGXh9ZgAtsg7Q=
X-Gm-Gg: AZFdTZeWkLAajbYCPo42GJEfMookJNCZwGv/SH3oYzaLVEwOhvNUMIFW6yeAcoYrjh1
	YDBBS/l/xXJxAFMQ899FJMhnxr4xo1SVGaMxS6gThHqmOtS+FP/S8l5L0WZYkpnPSTtcZGVwXhm
	FULi5LeVupc8LiyA7/gyQioCwqNjM2Isfya8SHFpxs4DzzaNkfqfiUAQ34CMsqYj7GoelR+f8mD
	XFzn2mY2DvTCyiNXfsbMVm2zMwTw28D5YT8TswpP+3xqOC6h4JfO2elIyy1yySSQCei5Fpj5Nin
	WJ1Jj6lwSxidTj5GvbeSrgER2bp34nNg667wzufTFeC92ZtDEY1zMMNa8idvvztoIaQaz7UDlWv
	AzuqgjNkUoltILmviNIQn4zPwmM72a9Gt8fpUI5xFUyp5VgmPmB3SbxEq7hoG5+xhJsM/TShl8M
	scH0B1dMZiDYEg3Zi+oNKQzA211ywcXjGOhGsOzl7RQGtiHdqYUYIVcHzXSARckMRx9NR2RwFZD
	zKrNxDjA1aRE/nSiLynu0WR4syFZ6jcIIUbn9tXO2mZcif5JOyUm7HZYhxr3QtJO9T5z/CY5BZw
	a3LmXxg8jILfMIvqyXIlSZffi1OWA0Rsemt/d/70afIg8E/BqZ8=
X-Received: by 2002:a05:600c:5494:b0:4bb:a5f1:fb56 with SMTP id 5b1f17b1804b1-4bc34d523a0mr85288265e9.26.1797196421919;
        Sun, 13 Dec 2026 13:13:41 -0800 (PST)
Received: from localhost (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bc906765b3sm80384275e9.3.2026.12.13.13.13.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 13:13:41 -0800 (PST)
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
Subject: [PATCH bpf-next v2 01/12] net: separate XDP program validation from installation
Date: Sun, 13 Dec 2026 23:13:23 +0200
Message-ID: <20261213211334.3483437-2-razor@blackwall.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261213211334.3483437-1-razor@blackwall.org>
References: <20261213211334.3483437-1-razor@blackwall.org>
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
index 161f7c14c14a..6bbcb368fd83 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -10643,6 +10643,9 @@ static int dev_xdp_install(struct net_device *dev, enum bpf_xdp_mode mode,
 		return -EBUSY;
 	}
 
+	if (!bpf_op)
+		return 0;
+
 	memset(&xdp, 0, sizeof(xdp));
 	xdp.command = mode == XDP_MODE_HW ? XDP_SETUP_PROG_HW : XDP_SETUP_PROG;
 	xdp.extack = extack;
@@ -10701,14 +10704,28 @@ static void dev_xdp_uninstall(struct net_device *dev)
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
@@ -10747,13 +10764,9 @@ static int dev_xdp_attach(struct net_device *dev, struct netlink_ext_ack *extack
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

