Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796610270;
	b=yrSSUUSEdFWH8I+1ZBf9yFj5B1UoEyNmrHe+Jk7noLtL2568iHhfJIlrD1ZTNzLntrc4
	 haImpwvikHIS5vd/S8JzcGDAqSRC/Y1/MnzaALEIaBISEggZEg23kpgIDClA4VN0K+MOW
	 N8ODoqycISTFT54DRTKG9MwyTLwZOI2bdpfFpiOydb0Fyq0SVp2iZx0xcXW4n+Rjup/mf
	 trE0mDuSnf2YDjkNaD34/gg1M7uG8905w3+V5hjnPk0tSXxzPpQOFh8uYtcMiH/UB46vy
	 fcWrA/4DwsJumLJnhAm8g/aIwhFkIRbnc54Aw82GHbaZ4kbeyXpiwUTF/9x+3a1DrHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796610270;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CIowvyo7ZInmWtnYjgy1LtML5KtXQj2hftUXqUum1e8=;
	b=PHKQ1gv/zbpKJOYMbwZI+aWIcAQr94nRRsII1XyVPMSdQ0GozYDf+ivYa1wo4RbzbwTm
	 2qEeY1edlNBWAWde168h+Y2nOKhQ5a6trgPV4LKWK5GRfdekCoxENKFddy+Vx7KuEO9/p
	 ERfo9ORb6iu4W3ogtPfL27xli8wlE6vrDhZniHca+08z6U1YMWWqWz8wLp3m1zh43/TaP
	 GEE7wRFsdNcaqfPiDb69LhWpp6XLOHVFQXsOquQ7YOMPw/HRo+CFO9B5uhQuPeuu7fEKj
	 9kPxTQEQaKEs7PiPEORT8V1mW1j+iF32RmI8sJvgtex8wJocvJHb34l3JTD2Lri4Ktg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wY9I1CmM;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70465606A68D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 02:24:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70465606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wY9I1CmM
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f0458cc9easo28126185ad.3
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 18:24:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796610270; x=1797215070; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CIowvyo7ZInmWtnYjgy1LtML5KtXQj2hftUXqUum1e8=;
        b=wY9I1CmMPT7OarAfMm/MFdOV7IqeAoQ/0ZTyDzdsRbzOsjpz/PQeNDdorK7Txonqmn
         UFZ1g0aVknvnEqDOHpJsjnQ/DStdMHR0aYUBAXguwuNj88JmxJ/GshSrMF8UNg+9o8wg
         IQaeMSJ1tdJdME3vawt8DX3UXMfmu7Svr+/RFRREmauMo09XRDW1/KKvltvN6VB0PbGp
         NrBqrxhP5luAAbd4kWoEIhuM5cfG+S3FZ7v0sphlvIawLLswQhAmWxa36DxZSldCwBZ1
         /Eb+YsPnEfQlo8KnJMTgYbsfEV6AKx5oj6Mjx+RLEm/LDtU70axO8yU5l7lzuI6yQYVh
         i+TA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796610270; x=1797215070;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CIowvyo7ZInmWtnYjgy1LtML5KtXQj2hftUXqUum1e8=;
        b=qPtI5obkd8bJ0SBjxlj1MGMOJQ+KhzrklF7ghIouNUsIi9KGLh3UPQhzOuqxIRdEhb
         zZtFvkO7UTV0me0TPJIZXdty15reMmo57/A3unMKgrq/NRYEDIrKRDAyCwwiBgDYlljW
         +CWdCVOtGZ2Db+Vrcb76FzaDy70Q3fim3K0Aoeq9OmkWvPaQ0tuRADR/KYpNPC9DLewr
         B8+cYR22QwzxmlV4DwuZUL/ysplAhFb06gcRwNzWekiP/vPBfNiNm7mmbeI52MN/XIos
         lsRXLGA3MFdmzaZYbsNyMedqPS+csJ+iY3t4PNiKBEnD2Nj0cS0o6ZkYxIEHauXuKu8H
         zZ9Q==
X-Gm-Message-State: AB4q+uE/wmGEwju4/IWMyNN1KO8Zbf00GekDkKlyAV4KkGEzYN6EAV9w
	rUJO56iRLpeTj4gIivDc6wImgQHy3LpKMBPtPG5a3SycC7R3cZ4GrlrZFMPF0GaT
X-Gm-Gg: AZFdTZfOK7HK3dx4/bbT0M0NcrjTWDFCos31jzn+F76JD9HhloiaeHWt1+jZRxgedy9
	mBjAvLoGTCr/XQ0xIgOsL5GxSgQw2JQ0jm10SezBEkuivwl0jJm4SyHoa3jDHUF4am9f4Wfw3hs
	sb1HM16VPUcCQah3Jm8+0cpxnnZpP5ri/qxcBMZERKPKzeoeW3LVF2fSXVWkr4OHxlEW398DJOF
	xLXo/0ds2UCyNjdzQKDz2il614hyMjKYvUjSiIXalPOMm6+G8Xa/TqSikbZ6WoerGIaFBn9OV/u
	DBYKuRBY7Iz6VNYtpwLjaFAuhYFU93yitG13cGZjnnvQxvHS7JnEoSgGWQnhhEsah5IW2U6+UcM
	0kaOVl9IYacThTSZkW32aEE8zN+USgp6qO0rPdkOWm+IHqfanurZNOytQHkytu6Qjqte12bse2N
	T5d4N9SVIKnXcFaNIrO9Uyl4rj02F7pEeOpKebVSw9m1lGAIuD74PELy897IrlnMfH5fEyyha6p
	DnShTAeYwlrQFWurzBM5k1icxALBrXx8PLIvtaIAHVfy+Vs/8jf73feEV8Rf0EuPth56l1t3FkC
	/KeXaYurrXj964vGZbeWOZWP22CVw6hQyX/LEFFWHcNva0hgIlTtZIbdIQb23isYdHZ8bkxV5Iz
	5
X-Received: by 2002:a17:902:c94b:b0:2e9:5c55:c46a with SMTP id d9443c01a7336-2f1b9eb44cfmr96014275ad.7.1796610269512;
        Sun, 06 Dec 2026 18:24:29 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac1:76a0:d30::1d0:db])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791c0e3sm40003505ad.33.2026.12.06.18.24.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 18:24:29 -0800 (PST)
From: David Yang <mmyangfl@gmail.com>
To: netdev@vger.kernel.org
Cc: David Yang <mmyangfl@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Subject: [PATCH net-next v6 6/7] net: dsa: destroy the bridge port before the leave on join rollback
Date: Mon,  7 Dec 2026 10:23:55 +0800
Message-ID: <20261207022358.37700-7-mmyangfl@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207022358.37700-1-mmyangfl@gmail.com>
References: <20261207022358.37700-1-mmyangfl@gmail.com>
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

The join rollback broadcasts DSA_NOTIFIER_BRIDGE_LEAVE before the bridge
port is destroyed, so drivers' port_bridge_leave() see the port still
bridged, while anywhere else (join / leave) promise the effective
configuration is applied before that method is called.

Mirror the normal leave path and destroy first.

Signed-off-by: David Yang <mmyangfl@gmail.com>
---
 net/dsa/port.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/net/dsa/port.c b/net/dsa/port.c
index 54c970984095..66dba29fade8 100644
--- a/net/dsa/port.c
+++ b/net/dsa/port.c
@@ -509,8 +509,10 @@ int dsa_port_bridge_join(struct dsa_port *dp, struct net_device *br,
 
 	info.bridge = *dp->bridge;
 	err = dsa_broadcast(DSA_NOTIFIER_BRIDGE_JOIN, &info);
-	if (err)
-		goto out_rollback;
+	if (err) {
+		dsa_port_bridge_destroy(dp, br);
+		return err;
+	}
 
 	/* Drivers which support bridge TX forwarding should set this */
 	dp->bridge->tx_fwd_offload = info.tx_fwd_offload;
@@ -534,9 +536,11 @@ int dsa_port_bridge_join(struct dsa_port *dp, struct net_device *br,
 					&dsa_user_switchdev_blocking_notifier);
 	dsa_flush_workqueue();
 out_rollback_unbridge:
-	dsa_broadcast(DSA_NOTIFIER_BRIDGE_LEAVE, &info);
-out_rollback:
+	/* Align with dsa_port_bridge_leave(), so that drivers' implementations
+	 * always see the port unbridged.
+	 */
 	dsa_port_bridge_destroy(dp, br);
+	dsa_broadcast(DSA_NOTIFIER_BRIDGE_LEAVE, &info);
 	return err;
 }
 
-- 
2.53.0

