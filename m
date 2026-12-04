Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796393790;
	b=Gvl3KRcLl1zNwK+sYOlv8qrmNFgNhgHsAQRnPDmB4IK3vCp2jGb+4fvtUja8nT72oHy9
	 sGu5nidKwLv2pw9VB7W8mbqmyP3YzoW1TZasN4PNPcO9bV2LnRAgvovSuMU5T+WX/jF7V
	 v59xSEyUgKm3scStkhNrZVltsAQ5GHANjyO34nobhfAOMbOkYZJxq6HJRLzLzpgJzbnXH
	 3IKNgmlxd5Fn1EUD7bmHrTmEeqYqmjx7hyKm2o4dgMYItCuiGMR5HMTYkulT2gqXaaJCq
	 Ty5bfkEzVfiKo30wpumhRxC89nW+Rm5jPO3yF/uwORgz5B0a726SLh2TQP6N3tDudxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796393790;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VLGf9u7c7A102UqJ5lZze9NAfJrbIB5Xz8DKrNTC0GU=;
	b=rfYo5HXDuenxlTCUiF/m3mx03iVRqRd9kY9eG+oLx34XOi7MMTZuwWnAS3XpFP1BuOEH
	 Oefx8+LnSTLicZNwNAb4NBwC9wEM6SOd7O5eeGlgoVHAr1u9miU0h7WGsJvZh7EIcM/ov
	 TIJV+twHQ7RQbGRUAKCwIKM8+Pf4mQyhjQLqw7OO4Mv6HA+N67xXTMxufXwIUSJFnIuVU
	 YfCgZtUgCCdZ1I6hM1UHfsN/dbSvbFsj0I1wCBzoX6mGykqm9Cj8WTZSAyq385BmEjCt7
	 eYV3O1zuRyVu9zcQlWSoaQ5Q0ZsNSl+vDddxMnAPn8W8z/ibC5vSB1j2aimDztYQx2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GN7Nye8O;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10BCF606A332
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 14:16:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10BCF606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GN7Nye8O
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-386c71feeeaso1215535eec.0
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 06:16:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796393789; x=1796998589; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VLGf9u7c7A102UqJ5lZze9NAfJrbIB5Xz8DKrNTC0GU=;
        b=GN7Nye8Owgpn2rxkD7TGF3HoWuJx31OHMOTLycyWV7k7052ixVtkRB06yBJo2ziyRw
         Rp0hupSrAmJQzC692njcx1Z6nTxaapXd+V2KphSpMoDtUHiIEfGr36+DIUNL3/64ecQX
         Rbmukplaz8m1FdZxvPFtx7AeVHO42SMkyWMSRHrLLnCOAOD5RBgh3qMV3krMTm4wPaCL
         CCYYDwa7dvqDEKp41s1s5b4u/+qrIjSFw+sMOeFpC4oPqQb1v0lRuhS0Mw2Gv13pR4hq
         jAPD2jpGBq/t7CIgKQGtyHc4VRHlVfqm1DWHjRgpXcR4ZLx07irSIn5BZM0DM5BhdxUl
         I7lA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796393789; x=1796998589;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VLGf9u7c7A102UqJ5lZze9NAfJrbIB5Xz8DKrNTC0GU=;
        b=GVnid9vvbJRLS8kKXquiYGLig8ERZRd6LFKQc9iGSk92EeYYUB3jeDkiEskS+exTz5
         GbtM4L2LT4MlRQ/yFHpl3mMmFujl2fMkyDhmGjs0fg6i3QMLy6bs+Z2cW6pgZPqT4rdI
         fv8+y1023aXNqOFJOfWrHZXNwwLevSDl9cPSgs3BxcXqSYyEzh/OCBl1LYr0HPn5Zcfi
         iakPabhAUcM6UsuKowLP5Xl+74LHpUuMGvM51Sjd9cVxKV69B3wMF2eHGZpKxiHfQj8g
         uzSHghvCfkt4ol+4gpS3IunjMGSCj9qyYAOrq5A6nxOwzv2w+L5S5/y3eXnUPnmuRktn
         gFZw==
X-Forwarded-Encrypted: i=1; AL+hErHf7FKT1Qj6F0wLNTrpm4qJP5P/qzyUvE82QQaJVIQsht9FbFxFjuoWVX3hoB/ezvLj6xNZZpA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHwEd3/xMs2KOv8/qi16Ok4y4zWAS95yuyJX0qSWnbvnGnz0ccu
	LPFo1yk/yP6GTLr3vUKorG3NXQJavIkccfVw1Dbd9Gzm56+BILJ7uXm2
X-Gm-Gg: AZFdTZdqP+TdwceNWMsXNlqjWTGv18lJsDv1Cz2qNoc5zKFZEWv0SqjbwWhlxBwRYWP
	jupy8PGXQgE56kaYo4jCf8PHQab68p73tOADgXzKrgL7kKCs18nqNUSPoFJRFJ+zvrS2GD7jCUa
	zLqob9jsquELKsyT29Zi1o0nhNbLnC9xQORFlPxpSWciVI8Kgn3206WN9GT6OsmcqdPjiSin00H
	I7JjRsB8yvhCpzM5uxPo1zEfHYwhnmEoosDB3tqBtSxomECDHhwivHuGWXOb3GXebtXJgmx4pQZ
	7Yrooyjiq5ae2PCmAAhe4e6xOENfQr4LBOndZ2YpOty19akph39ZltkLeouxfiuBdoSblE6dwHU
	KE141LuuOzeAl1NDiXETNOsf50eYtRl6RyTEOmyfr/J6eQbU9/9HfVJ6wHt/awNz2ffX7JS3A9b
	aM6bRyD+AZLTA7dlnd7M70uAd3/R3eI6iSVXZ4tRp5nqJrAv8dc8Ehjiy/TcI3SYPILn2RV+yim
	MZSRI9tdnwxoMAfxZ6+Cv3PB7jJL0qu94VF4Hv45aOkNWMvU80K+Im8nZOspudIF4aHLQeXY+AO
	5EGvGAWoVmbKtQA8FIv9cCg0DMmUpCarbugKxrcn3feqqN/yjRvRsNpLtq7AtjslncnyrEV0jp2
	FtOlt
X-Received: by 2002:a05:7301:3f0a:b0:387:4f69:3c1a with SMTP id 5a478bee46e88-38752018ef9mr3003800eec.1.1796393788921;
        Fri, 04 Dec 2026 06:16:28 -0800 (PST)
Received: from ThanhNguyxn ([2001:ee0:4101:4a8f:904c:6010:5c68:d210])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38751f0f658sm9702261eec.0.2026.12.04.06.16.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:16:28 -0800 (PST)
From: Thanh Nguyen <thanhnguyentuan2007@gmail.com>
To: Jakub Kicinski <kuba@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Jiri Pirko <jiri@nvidia.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+a104228f8a378b00e6ad@syzkaller.appspotmail.com,
	Thanh Nguyen <thanhnguyentuan2007@gmail.com>
Subject: [PATCH net] netdevsim: allow reload_down when current netns is exiting
Date: Fri,  4 Dec 2026 09:16:19 -0500
Message-ID: <20261204141619.1630-1-thanhnguyentuan2007@gmail.com>
X-Mailer: git-send-email 2.54.0.windows.1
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

When a network namespace containing a netdevsim instance is destroyed,
devlink_pernet_pre_exit() reloads the devlink instance back into
init_net. If debugfs dont_allow_reload is set, nsim_dev_reload_down()
returns -EOPNOTSUPP without tearing down netdevsim's per-netns
notifiers (hwstats netdevice_nb, fib_nb, nexthop_nb), yet
devlink_pernet_pre_exit() still moves devlink_net(devlink) to
init_net.

Subsequently, when nsim_dev_hwstats_exit() runs during device removal
or reload, it calls unregister_netdevice_notifier_net() against
init_net instead of the exiting namespace, silently failing with
-ENOENT and destroying hwstats->hwsdev_list_lock while netdevice_nb
remains linked on the exiting namespace's netdev_chain. Remaining
teardown in cleanup_net() then invokes nsim_dev_netdevice_event() on
the destroyed mutex / freed nsim_dev, triggering
DEBUG_LOCKS_WARN_ON(lock->magic != lock) and a use-after-free.

Do not let dont_allow_reload reject reload_down() when the current
network namespace is already being destroyed (!check_net()), so
nsim_dev_reload_destroy() cleanly unregisters all per-netns notifiers
before devlink transitions the instance to init_net.

Reported-by: syzbot+a104228f8a378b00e6ad@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=a104228f8a378b00e6ad
Fixes: 6b3e73774815 ("devlink: fix reload error on netns teardown")
Signed-off-by: Thanh Nguyen <thanhnguyentuan2007@gmail.com>
---
 drivers/net/netdevsim/dev.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/net/netdevsim/dev.c b/drivers/net/netdevsim/dev.c
index c6b17b387..f016a97e1 100644
--- a/drivers/net/netdevsim/dev.c
+++ b/drivers/net/netdevsim/dev.c
@@ -951,9 +951,10 @@ static int nsim_dev_reload_down(struct devlink *devlink, bool netns_change,
 {
 	struct nsim_dev *nsim_dev = devlink_priv(devlink);
 
-	if (nsim_dev->dont_allow_reload) {
+	if (nsim_dev->dont_allow_reload && check_net(devlink_net(devlink))) {
 		/* For testing purposes, user set debugfs dont_allow_reload
-		 * value to true. So forbid it.
+		 * value to true. So forbid it, unless the current network
+		 * namespace is being destroyed.
 		 */
 		NL_SET_ERR_MSG_MOD(extack, "User forbid the reload for testing purposes");
 		return -EOPNOTSUPP;
-- 
2.56.1

