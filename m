Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796814934;
	b=Dj5OyOCpa+7x0LfD7+x9+G68CLk4S/jTQm026541aV38tflMhMslyVIW8MFSGi5QSlGS
	 ImpUeIX0qypOPau+2c3gT8EqLcV5xL3mURw7hvnZvuNz9RHAZC0v9tNdQIoadfwDDzERg
	 4pftPtoXe18tljhbHle99eZgM01CG43vnI0wywyruHv4RwzTfUkDoQZvUytxYnEiFOkQx
	 meLLRk8aMC0zzeqZTbenJDK9O7OqYNBJqRWbt36wnsYN1HIcgj+4EsEfZN8+1EKZrhttf
	 wIXtZ3IremA8FG6vINIxIRErzZygCafaIxuYEqcoR7gJWoYn9M2aLwBTnM6dkkKWi1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796814934;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=CB1NBqF2KAYQLD9Sao+b7u77uRI24LO4wRGD7t+wtG8=;
	b=uHyZ46wwvuMUTwa2vB7DK8OoLffW5UMEp1XmcbkXCRc4I4gNzHXyredpRSmKhS2p1Hlz
	 XMKyR+bED0LAPZryWkP8PLM6hQuKP7jU6ceiKk8wqtGKwHOg0XxJjibV+KG+xiz7sWe/U
	 y+R8CK8ZBLmz6XjvurOKupp/brlDe8gf/ZxLO865O0GcIaASHkucJXHH+ZW18K2yXGq5y
	 TO6eSJ5zY3n5TvLIBDMpGIzFBaMZkanvtjDbB7Bg13xT9AcFoPQUbBvVE8YGMyK+d1O6q
	 33bN2ZfDGneT9oyKywq/0LrsVvWUPL857nM0tr8NPwAl86Ys6P0EHvNxgEyt2t0jx7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=C7VGsua8;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0512A606A32D;
	Wed,  9 Dec 2026 11:15:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0512A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=C7VGsua8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=CB
	1NBqF2KAYQLD9Sao+b7u77uRI24LO4wRGD7t+wtG8=; b=C7VGsua8zdrlbKzNaw
	ThmRioQHmi9NNcu4eNQauey5C2JP+iVzeOf3yMxiI96TBTzRww6RZdQy25apgbee
	nc2/rSjhkcuaIWPQzyQf/W3uyEa9ICyES+5L/EGE4EGmlPgtS1x9Srv0+6tB2V0b
	UcSQbGhvxr0uB8QwcwDwzz/As=
Received: from GHT-5854251031.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wDXP0kiOBlrJ5jVNg--.4755S4;
	Wed, 09 Dec 2026 19:14:45 +0800 (CST)
From: Wanquan Zhong <zwq2226404116@163.com>
To: mhi@lists.linux.dev,
	linux-arm-msm@vger.kernel.org,
	netdev@vger.kernel.org
Cc: Wanquan Zhong <zwq2226404116@163.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Sergey Ryazanov <ryazanov.s.a@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>
Subject: [PATCH v8 2/2] net: wwan: mhi_wwan_ctrl: add ADB channel support
Date: Wed,  9 Dec 2026 19:14:40 +0800
Message-ID: <a5592d4b620ebca6bd290bc9d8d7e3eabd7ee6be.1796814618.git.zwq2226404116@163.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796814618.git.zwq2226404116@163.com>
References: <cover.1796814618.git.zwq2226404116@163.com>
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
X-CM-TRANSID:_____wDXP0kiOBlrJ5jVNg--.4755S4
X-Coremail-Antispam: 1Uf129KBjvdXoW7JFWkXF4fur1xKr4kCw45KFg_yoWfCFbEg3
	4kXF9rJrW3Ja40kr42gF43uryftw10qF4kXFn3trZavry7XFy7W3WkZr4Dtr90yrnruF9r
	WrnrWa4Fyw1fJjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7sR_2Nt7UUUUU==
X-CM-SenderInfo: h2ztjjaswuikqrrwqiywtou0bp/xtbC9AU4j2sZOCWW2wAA3k

Bind the MHI "ADB" channel to WWAN_PORT_ADB so userspace can access the
ADB port through the wwan subsystem.

Signed-off-by: Wanquan Zhong <zwq2226404116@163.com>
---
Unchanged from v7 2/2 (Reviewed-by: Loic Poulain).

 drivers/net/wwan/mhi_wwan_ctrl.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/wwan/mhi_wwan_ctrl.c b/drivers/net/wwan/mhi_wwan_ctrl.c
index a31d8540fbb8..50a3a940357b 100644
--- a/drivers/net/wwan/mhi_wwan_ctrl.c
+++ b/drivers/net/wwan/mhi_wwan_ctrl.c
@@ -263,6 +263,7 @@ static const struct mhi_device_id mhi_wwan_ctrl_match_table[] = {
 	{ .chan = "DIAG", .driver_data = WWAN_PORT_QCDM },
 	{ .chan = "FIREHOSE", .driver_data = WWAN_PORT_FIREHOSE },
 	{ .chan = "NMEA", .driver_data = WWAN_PORT_NMEA },
+	{ .chan = "ADB", .driver_data = WWAN_PORT_ADB },
 	{},
 };
 MODULE_DEVICE_TABLE(mhi, mhi_wwan_ctrl_match_table);
-- 
2.53.0

