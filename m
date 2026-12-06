Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796566319;
	b=KRdBxYFZuaQcE1KJnHPOMwfuY64+Byg9rKfajNlIvrFk0UPnuBeocARqOhHLlnF/7tO6
	 MemJ9XAyT6crYtpTidKA6jLzFRvsKn9BDdB3socegTtxUVRGAYU2FxAhBcK/iTFkbynea
	 4lHBs9QLZmgl9uLs3s4/k2sRevc/pWDni8UR+QMBPC27ZKkuVbziJug5BlPpfVAtPnWtR
	 eCIpdIP5EMWowLH+cZrKexqnucbfi5v033ZMqRw5agzglr8cR6vX9pTjm3T2vid20WpVY
	 yQ97gpDA+Xzx2JT4oHFjpJJQPgXhg8M1PiR/1mylD+huVfecyRE8bED7+pmRD/YpzNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796566319;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FvNb/0S2kL5sf0otB1LvDsDTlvJyxyCXr8Sm4S5+w2A=;
	b=1C8AoVHxvrRaQjP89CEN27JMnl72i7gbmrNldN97jrX372LC89tS+IGXjpRDZI4Ihhtg
	 I6Rciq+MXAikJ9gAG+JrNwymvRxIcf1iT8Jo35RVZs2+/F1uZt40ro4d8a7oWSxVRUcMY
	 Wcfm4vFZeqPKXM9MyVvJLMAYO5EYVFTCSixc+x+m6cLqSFc7Te+iNJcRa/yz8xzcj7Myt
	 HctXTyh6lZTEgHS0jcyS21NuVJkaRmjxfZSwk7AgFkW5an8mdQNsvxS4C3T+sPolr+FQC
	 8f7Sz+8vMK7KC4a3X03sA2E8IqXYfI5rt1mM9rPk4QruoKi6dVF8qkhzXvdB9uowNGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=puEd6Afm;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BCC5606A31F
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 14:11:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BCC5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=puEd6Afm
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b567ae3c66so1107967a91.0
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 06:11:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796566318; x=1797171118; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FvNb/0S2kL5sf0otB1LvDsDTlvJyxyCXr8Sm4S5+w2A=;
        b=puEd6AfmOsxTXvcI4LdOH6U/cqDEJvPIFaehuobFxJdzMrqg7ab/w3Zy5ERJwTk58c
         oPUId2OXCzC7ZPU/pZ1Qutm3cKdkJbcPW1IhfguZ2p3gELTWwZKfqkqK4fGavDEV1piU
         VKk3///Dkyb7F758a+/6BaXW1y+JztDrkGTIuaPbOTNXv8gV58EC++mZhycguWTBp9CG
         dqCOKoMK/nmgSDqJPuNfmLAM/7fupdd7DPTdC0M0MKTFM7szV4P/aD2ye4sI+bdKZE7M
         zHpj7pUa2ITqqWoY9o83Gzw2NU8WEMYoqCoR+9DPf02M/97mCdhn+elIyxZl5g3+Z6J+
         jc+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796566318; x=1797171118;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FvNb/0S2kL5sf0otB1LvDsDTlvJyxyCXr8Sm4S5+w2A=;
        b=HPPQxd7/Ch6TXpTLJF44a43Qy3DdhnA6rDEjl47tZp6OlgrBSW+xXSw81KXmScR4wA
         QGQCGmON5yIxpmjW4MB4suiCeFIxXlK3tzkBE3KXbE/mzQV10S+OoLiSWxaWOlmdYVYg
         j03ZZyZEGNrS/TWe3+TcknYO4PY8gy2gDHoZfbCohOprXrjp8jh7xSTwi+o2x0sVNzOi
         vOOPuXmeljTa+bAWe5Kb1nWBWH8vjSS8PevUIBuVXuYwk4eyyM8C/Ha1QKVNOvgzQZyO
         sLci0gh188T3dSt6uvtE7lni9hxErEJ9Vi19sioOF1JHXH9WYlH1Ehje8w3W1YYtRdSY
         +6bg==
X-Forwarded-Encrypted: i=1; AL+hErGmZmGupbo+zgjt83ynf/0EkuObYdj0DKJJWZsKTHrRs1QTvxUsq1ZfDAOaUxPhQ9GtCCWu83w=@vger.kernel.org
X-Gm-Message-State: AB4q+uEJ5MxSE0Q+VP7pKlUC4+Qf8EDSHhuXzDFREadboWuI0CAm6vrg
	wZ7A2DecpGrf8IofRyXQFTomClhEif7azCkVfva1+MlS/4d5mfrTpj2p
X-Gm-Gg: AZFdTZehlfj7C0WiRcZ1kRUzRsKSyEzezH85u1YGnhKRB+24Y2XcIQF3F/BPvhFZsyh
	T3eRddrlrCq/i3ZW+YYdjxHBJKrs0bY78EjTyEEgrLUuRuQ+N+I/TBkEyVEdwRTs7cp9fYNpPmT
	nVCb+EcIK9P5bsGP6+HBD05HfkVoqZmKYpeglpqigyMAdihx7r18lPhMF3FmOpCxBS5mPstzi12
	LopR2qo2KeH386rUwtnp/MF5BWpQHrUC4GahkbX+iiUWM954nnqtqAsaTjKNwmk8ExKJSLKhBCm
	p+13GGuD3lpmwDGKzwZKW8BJT50DoDGB6xWkzy7bwxGkCiz3qyP7nJZUCMsHjTYlLgJ3kDWw3ZV
	p+gOJcbCa8o3f1quP2UjB2h4wBTa0U9AYB9phzXNbtugD2z56CaWMi6uKhBdubQ2SjmICPetsTH
	TQzzFTEX0oEXRXR1I47gR5A4GT4Nu7xPY0b03wl1zgYkYFcwreMDWaYzxKdHSdunTBtapkSKLnh
	2370xb5hpX9iI6o+4Yg5wRKuwiG/XQU8IH2OWhZbI/nUL7tasdl/Qsbm/OfALgnRxePgkEICBGJ
	jvdKJnMVIYxyPRKLjIbe5tKgEjj65IddsQd5OKkeDw==
X-Received: by 2002:a17:90a:e18b:b0:3b1:2d60:66cc with SMTP id 98e67ed59e1d1-3b5e054af04mr7503071a91.8.1796566317562;
        Sun, 06 Dec 2026 06:11:57 -0800 (PST)
Received: from ustb520lab-MS-7E07.. ([115.25.44.221])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc37998sm12750231a91.10.2026.12.06.06.11.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 06:11:57 -0800 (PST)
From: Jiaming Zhang <r772577952@gmail.com>
To: Jakub Kicinski <kuba@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org
Cc: Simon Horman <horms@kernel.org>,
	Cong Wang <cong.wang@bytedance.com>,
	Peilin Ye <peilin.ye@bytedance.com>,
	linux-kernel@vger.kernel.org,
	Jiaming Zhang <r772577952@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] netdevsim: bound port_count and num_queues in new_device_store()
Date: Sun,  6 Dec 2026 22:11:44 +0800
Message-ID: <20261206141144.713822-1-r772577952@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Writing "id port_count num_queues" to /sys/bus/netdevsim/new_device
creates a simulated device and registers one network device per port.
new_device_store() checks only id before passing the parsed counts into
device creation:

	if (id > INT_MAX) {
		pr_err("Value of \"id\" is too big.\n");
		return -EINVAL;
	}

Since commit d4861fc6be58 ("netdevsim: Add multi-queue support"),
num_queues goes straight to alloc_netdev_mq(), which accepts up to
65535 queues in netif_alloc_netdev_queues().  Unlike rtnl_create_link(),
which caps TX and RX queues to 1..4096, netdevsim leaves both
port_count and num_queues unbounded.

With an oversized num_queues, both register_netdevice() during probe
and ETHTOOL_SCHANNELS updates in nsim_set_channels() hold rtnl_lock()
while creating or tearing down tens of thousands of rx-* and tx-* sysfs
queue kobjects.  An unbounded port_count likewise loops in
nsim_dev_port_add_all() under bus and devlink locks.

Chained channel toggles or large registrations hold rtnl_mutex long
enough to stall concurrent network namespace cleanup (ops_undo_list() ->
ops_exit_rtnl_list()) and netlink queries past the default hung-task
timeout.  Triggering this requires root write access to sysfs on a
kernel with netdevsim enabled.

Define NSIM_BUS_DEV_MAX_PORTS (256) and NSIM_BUS_DEV_MAX_QUEUES (4096,
matching rtnl_create_link()) and reject out-of-range values in
new_device_store().  Allow port_count == 0 so existing devlink trap
selftests continue to work, while requiring num_queues >= 1 because
ports can be added later through new_port_store().

Fixes: d4861fc6be58 ("netdevsim: Add multi-queue support")
Closes: https://lore.kernel.org/lkml/CANypQFb9VpwKA2ipZ32fddoehVvn5fBKqMYGOwXPjNQ7j3N_RA@mail.gmail.com/
Cc: stable@vger.kernel.org
Assisted-by: Antigravity:Gemini
Signed-off-by: Jiaming Zhang <r772577952@gmail.com>
---
 drivers/net/netdevsim/bus.c       | 8 ++++++++
 drivers/net/netdevsim/netdevsim.h | 2 ++
 2 files changed, 10 insertions(+)

diff --git a/drivers/net/netdevsim/bus.c b/drivers/net/netdevsim/bus.c
index b792ee10b1c1..39bcca0cd2b9 100644
--- a/drivers/net/netdevsim/bus.c
+++ b/drivers/net/netdevsim/bus.c
@@ -175,6 +175,14 @@ new_device_store(const struct bus_type *bus, const char *buf, size_t count)
 			pr_err("Value of \"id\" is too big.\n");
 			return -EINVAL;
 		}
+		if (port_count > NSIM_BUS_DEV_MAX_PORTS) {
+			pr_err("Value of \"port_count\" is too big.\n");
+			return -EINVAL;
+		}
+		if (num_queues < 1 || num_queues > NSIM_BUS_DEV_MAX_QUEUES) {
+			pr_err("Value of \"num_queues\" is out of range.\n");
+			return -EINVAL;
+		}
 		break;
 	default:
 		pr_err("Format for adding new device is \"id port_count num_queues\" (uint uint uint).\n");
diff --git a/drivers/net/netdevsim/netdevsim.h b/drivers/net/netdevsim/netdevsim.h
index fd5599cd3bb9..550681106290 100644
--- a/drivers/net/netdevsim/netdevsim.h
+++ b/drivers/net/netdevsim/netdevsim.h
@@ -474,6 +474,8 @@ int nsim_setup_tc(struct net_device *dev, enum tc_setup_type type,
 		  void *type_data);
 
 #define NSIM_BUS_DEV_MAX_VFS 4
+#define NSIM_BUS_DEV_MAX_PORTS 256
+#define NSIM_BUS_DEV_MAX_QUEUES 4096
 struct nsim_bus_dev {
 	struct device dev;
 	struct list_head list;

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.43.0

