Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797365561;
	b=v569qXQ/vl3+2TS8qqJY2UPEBxHg8jHBEkjHPkifkGBsw/rdOLyAYY8VIuN+GzsGuQOM
	 8eDxML/n5a3cuTky2i1H3qr+jIWc5vfr38LMXsGQmq9aEddWLd/xi4BejToAE0lSvzArs
	 msbEbB8CIakx3k9xKZsQXdrlx6HsInAJP5h1utGPScfL6MTdv9oJZVOfTrCsxnKincJpJ
	 iQhHXP7XLT4Xxk13Vb/uXrNaQwsi/7uWVu2Rpr82+RpHD3qGXs54Ww/GhkHa6E3nLsQPW
	 RCoUOK/oMz6/1xBnZlitkczNgYcGMLBwvZ65YFP25cYdh4nA7N0ovb9xEYih3kJrvng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797365561;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=D0mYeDJXxf1aMSBmQjjueVjC5zsWwk10cvrz1CZ7Vt4=;
	b=38IXps0zNH1bp6ZFjyKhABOV5U0SdJpXYNdV3lUv4fd9VZDDpZ0b8MrsFmZDeK2wGho+
	 WdqhRYjcKbtr79nJQu+d5LLFZcwjej4Ts6xYDx9Oou7BF+yLsexJC7SdgSs5uJggCix7W
	 ixhtDCMyBKw+g8/r1d/Rgga0+st6iGfQrVqRT9xP23QoUG9sUN30RqaD0l32vNqYDpPdE
	 BlFW4wlzsiVqsHvpavpa3FAspL02xhX6LPrWetV40PDK0tdARjjTBYqJ+KYoN20hw1RPO
	 QOQWVl6kvralkVCi4vdzXXHYa5MFEbDgvc/W/UoEU1EdZZcqENIhg4m6fG2/kO9Ce8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ikotaslabs.com;
	spf=pass smtp.mailfrom=ikotaslabs.com;
	dkim=pass header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=eNmP966Q;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E439D606A336
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 20:12:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E439D606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=eNmP966Q
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-ce1c01e6581so866790a12.2
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 12:12:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ikotaslabs.com; s=google; t=1797365560; x=1797970360; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=D0mYeDJXxf1aMSBmQjjueVjC5zsWwk10cvrz1CZ7Vt4=;
        b=eNmP966QyXRvyOzhyVjKoB+9Thw5qLjWxoWeYfYhV/xAyt/FoYbcmoq3vCG7KYeOCg
         HbPr+k6MUbg2NdPBMXttxqEP/6ecMU1z77lML7xZo4rFM3ZAamO7WpAiT7teptoQs5bs
         nCsww9NI3RVdZ+hKElzeTUoU7aHLSeIviX4LPfjMYUD1RcPSmP1y+mLHdhpp5T+RJBL1
         LQQIIXR//8GUDbSsiEjSRNirAtLwigQuggFlLwpDTnx9xIseRstMJu9sAt79NX56kFgo
         auNJVeiHCC091D6eRpKRyqoB4MtC6BY1twWUd1GLyAh8zdmxQjb9j59EQKpBR1MQ4XMu
         EDQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797365560; x=1797970360;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D0mYeDJXxf1aMSBmQjjueVjC5zsWwk10cvrz1CZ7Vt4=;
        b=Krv/HmGICXyRm0BiQ00tImPV05JHMMqW3WYOymGkiyGWGztQTy+s9ukqj9cy2w3Xje
         wthgOSIvO8tX/+vRMdcHjdOtOqET06cxRZClkrtlk653lXrZhApshSlQQjQPYLa9R8aM
         zhxDWOfz8hIbU+/7cJIM0g7CydnRwretPeHd54rTbUoYYOQbMoIxFlE8ZTZlTPQkdv3q
         BWpejM5jqOi8MrgaQ7/uRJvfkQjf5dGva3VkJruAtpiVR1JKeqIGrS6aJVT+bwm25XsQ
         XigUym+zgsDu99lXzZx2px1QP+ai03QvnO8/rfFkDI0RZ7XzyuD8ZscVF0MdDbJr9kSQ
         u/tg==
X-Gm-Message-State: AB4q+uGupyy2jdyLzzHyE0NX+1B7krF2X6yJSmNc2AXs2StRSVsZh2wY
	gXUukYjB9TdIQF5/AXnFhwNTLaBF2Pio+6ZN/3IwSEZge4fswPZvs5xt4PGjQuK9U6/S7dYnr4v
	N44rqdAO8
X-Gm-Gg: AZFdTZe48418NjV7ps20HdPkWgrDrcjcKJS5hRE/QgyzYw3oI5623Gwak+UVvWek3cs
	dR1DUwVnbJ/QwD12UaVe0TdcGM/Ersb5uKzt9FRHO8t5YF8UmGCYMnnhhPuW4TEqsu66B3MNyI0
	i1JzFDWpH9EWlOdWEdTIpk8CUGsu+Pf6Mb3C6ZRoPLMaLTmVOjUWSjhfiYvTlqjdNZIAUqN5jcM
	ey8vdFAOXEqCabB6FDlvozNJL+q+aHK5z4cLmewXzU6Glgmbk4AZ58JP4EG74VLXuqTJymZ1kr/
	C4WTuGhT5G6IHckkqFLoNUZcqb3Q0SNqZGQeqcbLamw6iKK2kwX240InUoJJTVy83Q0znoPpdIq
	ep1ppJ3dIPgVXCOCgk6BqQOP0eIQcGs/wTc+8RLAxiJEgJ2jp8xcHF/7PoYDcy2ylfwANeIzfZH
	X2TwhAwBfPX5S0fMxeqgwiNies0QvRVUdpdlDTBIpcVYXL6tKanZebHHHUmt0zNl0htyJXndpb7
	Qr0WM47EqCwxOid6cYfJVR71wyHoar3mCSrPz3OIOUuKv+u9InURQx8z9p0KawF5h8U/DAzApdQ
	AGU75Cil85senPe1U3CWO/ZZyPAcgQiWj3d8VVT7lff+1lQTGCKFgqqaPG/jOJFawPE/aXjvbzb
	IMbtd2L4/Tpaum+1oZmYB0v4AXFIYyRVFsDkDEAON5rqQfCJEkBIkQP20mcvIdFik4+BtmK+n4U
	xIT7VthqBhwIU=
X-Received: by 2002:a05:6a20:e211:b0:425:7c5d:d6b4 with SMTP id adf61e73a8af0-42831fbcb2emr405163637.66.1797365560103;
        Tue, 15 Dec 2026 12:12:40 -0800 (PST)
Received: from gx81.localdomain ([240b:11:99c0:1c00:9e6b:ff:fe84:e26e])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3da589ae3sm268413a12.0.2026.12.15.12.12.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:12:39 -0800 (PST)
From: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	kory.maincent@bootlin.com,
	vadim.fedorenko@linux.dev
Subject: [PATCH net-next v2] net: validate interface names before requesting modules in dev_load()
Date: Wed, 16 Dec 2026 05:11:43 +0900
Message-ID: <20261215201143.1215691-1-ryosuke@ikotaslabs.com>
X-Mailer: git-send-email 2.56.0
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

If an interface lookup fails, dev_load() can request a netdev-<name>
alias and fall back to the bare name, subject to capability checks. An
invalid interface name such as /x.ko can reach modprobe as a path.

Call dev_valid_name() after the lookup miss and skip both requests for
invalid names. Preserve the order and behaviour for valid names.

In kmod 34.2 and kmod 10e8668512e3, modprobe treats an argument as a
path only if it starts with "/" or "./". A dry run with regular files
present looked up x.ko and netdev-x.ko by name and treated /x.ko and
./x.ko as paths. dev_valid_name() rejects slashes while allowing valid
names such as x.ko.

Tested lookup results, capability checks and alias handling with a stub
module loader.

Codex assisted with the change, tests and editing. Claude Fable 5.2
drafted the v2 description from the change and test results.

Signed-off-by: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>
---
Changes in v2
- Document when dev_load() skips module requests and why.
- Explain how modprobe handles bare names ending in .ko.
- The logic is unchanged.

v1: https://lore.kernel.org/netdev/179706591595.3321089.17649596030946817700.dev-load@ikotaslabs.com/

 net/core/dev_ioctl.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/net/core/dev_ioctl.c b/net/core/dev_ioctl.c
index f6029f60c1dc..4649f48c8cc3 100644
--- a/net/core/dev_ioctl.c
+++ b/net/core/dev_ioctl.c
@@ -649,9 +649,9 @@ static int dev_ifsioc(struct net *net, struct ifreq *ifr, void __user *data,
  *	@net: the applicable net namespace
  *	@name: name of interface
  *
- *	If a network interface is not present and the process has suitable
- *	privileges this function loads the module. If module loading is not
- *	available in this kernel then it becomes a nop.
+ *	If the interface is missing and the caller has suitable privileges,
+ *	request a module only for a valid interface name. This keeps paths
+ *	out of module requests. Does nothing if module loading is disabled.
  */
 
 void dev_load(struct net *net, const char *name)
@@ -663,7 +663,7 @@ void dev_load(struct net *net, const char *name)
 	dev = dev_get_by_name_rcu(net, name);
 	rcu_read_unlock();
 
-	no_module = !dev;
+	no_module = !dev && dev_valid_name(name);
 	if (no_module && capable(CAP_NET_ADMIN))
 		no_module = request_module("netdev-%s", name);
 	if (no_module && capable(CAP_SYS_MODULE))
