Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416640;
	b=jA1DdhTMJJjjJL9iYNJUYUM3Dd9teSbA4UroEzfB9zLjzzbocSn23JwjXlPhkgUiYW9+
	 ZZ+lsr5fswDKCKB//R823fjpWodN79IVgKlo1xZFoZTZ1JPmJlXQYHmHOZRQsAvQTtRik
	 KN1EPkqnxCEuBf8x+w1WJRJ79wvKSc1Wc0rq9DxZ2vDw1HHI5VILYgn+e6gMKfbf0OmGX
	 CR8kUO1+M53StLoclqI+eCqoeQXva7qQFuTIVyZTvMhzckjahZVk+gau3uB7YT+inwswv
	 aQfUiYRUkRMDxhvIg1VajYUQX8whAjyy99+CKhn+vTQTyaOg2niGKjolS2jm9rg/cFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416640;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7fKCWr6GdavLPvMPG0MNsO1tuZjPmbgOExFQruCo+/A=;
	b=xdzMIn/h3/JWvRJ0sOxY6WQyeYywElCKyC0XEhsF4t0wCT5jlqFYdvu4dLuiLbqYqCkM
	 4ZGDC3oqu6GvcrvorO0f5GbE8LnivPZ2pryAUoAAGwnvbdGG8YwSLbkSZzPWprDv50mVk
	 icq+qhvKokJGoE0hTYCKksIhfqDt/DuKhGNy2KZyGjyeOgCTKbXJJMYVSHaqVmOC9LJAa
	 Y7GXEZPlzrrf7Oc6mJuvzK1TjmdXuCea5AucrxJ4RH04HoOPphsS0wzXnxQHGs5XMF1T2
	 kKI0W5pWq4v0QcYOgcV/K8yt2WZrE86dKaQIcVBINqAbCHIfwizl9d6JIRiv1LTXsIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jCbrt1qQ;
	arc=none smtp.remote-ip=74.125.227.135
Received: from mail-pj2-f7.google.com (mail-pj2-f7.google.com [74.125.227.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D271C606CB2B
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 10:23:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D271C606CB2B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jCbrt1qQ
Received: by mail-pj2-f7.google.com with SMTP id d9443c01a7336-2f0c72f9a1fso13486425ad.1
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 02:23:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797416639; x=1798021439; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7fKCWr6GdavLPvMPG0MNsO1tuZjPmbgOExFQruCo+/A=;
        b=jCbrt1qQ3BBOhkjAQUyUpsk3ja5PsDOxjWUVPdvV3XlzyFdEZbx5pz0FvBfd9sqbrs
         eAaRVyiw6u5fcDqs5QbV2VYbQkrPjDLhfcYKefydqONcdnrOyFNce6bflkythUu9AYSg
         hQa33w1OrfozL2I7jIOKj+Tl2CNy8uO6XlFYT5U0UDD3eWXCf35eRz7TMklONZAAjm9P
         pdreVuLkXobY7b29Pk39uPNrM+qDZ3JI3sknGVzQLpYb0WqC0nADSkok6M2CQw3fYNiz
         DAaLIhrWA756HBLLFGZdLKm8OmZc4huyXfDmGzIMyMfEF++HQhCH3Agk3z0sFQVhWxB1
         ye1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797416639; x=1798021439;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7fKCWr6GdavLPvMPG0MNsO1tuZjPmbgOExFQruCo+/A=;
        b=t4/OvxK2Gcwagjb7FSqNyTuMfsV4ENUWiGBw6jwaiN/j1d5vxA0qj4l77EF6ruV3ds
         S1RC6rFA4wV573Zu5q2g5SLEOucrD8Bj4fhJNpFI+xdd8OMKywNM0LfDU/lshn8WAZ5F
         Y0mzFbyUZ0uCGxZWhZKRvyCAi0KYo1obFxHlKee3qjFnr5AfgeW+N9p0Bc8D3gG67HCZ
         ArKPDQMNhMQj2Wo6fYk85gfKXVT62fCntzDcWwdBFF1esxq6mUgM6I1M214SsoivVuLH
         ADa9kEDkFkdgaMnHbECCaiiz+9WX07qqmczRxmjfq7yrCrPN8JxSGcaKWWKDCmwH13jj
         zq0w==
X-Forwarded-Encrypted: i=1; AL+hErGc2RSKi0TFbGNcnMhuDjue5lR5All4P4ShXfIm8ih54puxzVgQNjHb6It6rbKxpiLHkhvEKGM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEsxcEB8ieKEGj7IE5QQm4aC+6v3GrpFQTNKuwVvmxM7lQZxo3s
	tPfi2sVkgsr/lvoi79ESM8CGecb0DrZPc6QKiolE88fy9I0hbyb8MC0=
X-Gm-Gg: AZFdTZf9zLsNNjKnnLKFUulCSdAcY8BNXdUYStMkYOQtaoUxv2YlVNoc6WP5kFtgc+8
	O9Pj473D9L8e3sqlZc7Nn51g7qncnKFT68XKkVJoOLrXrv8irWxJnczJe0fphjUFXplUuQFwM3d
	cfZ8kCWtXg8lELzAQi96KW+aeTMfzHrM2G9W0gDOMq3s6BQCf/Toy6EBZnvUyMXU3a17DeCFhh+
	NQYKsQZthuZW9wuPs/KHu8E2SuD8BX/3ArbB0AtkLEYcv5qFS0Q0epTSIy26Bxsg/u7xMb/rkqZ
	dJRfPoj4akMzjMqXfLDELZm3pJTlOZ+UbU59Y369Ih5ymgAf3zqxyZQ32OePu6XfbuNlLfETTqq
	mw+mxt6CF5wU2FpO60t2bLeii3kNWORb1mStbJgoWKzQUwizCnv3Wfdfd/cAcWEcvxkO9OXlk8s
	EhvjiO8W/Na31CfEoXdBNfw+u8TrfVKnl4Y/QKWSmkovY6mq5l1s988Y83wPbd3dlH1wog/1PAm
	S2b2FDfEwhUiYEMTLOx1NTuNqEgFRiGzkj2dsnHUsNsJ/cllSAtvk3XhAqxwVzsCa8ylm5y9WFJ
	04ZdwYYDfKt8D4TUPmwstqXlxmEUKhkPVZr1LENP0viS
X-Received: by 2002:a05:6a20:c895:b0:3e2:95fb:8cff with SMTP id adf61e73a8af0-428316d8cf7mr2451573637.55.1797416639182;
        Wed, 16 Dec 2026 02:23:59 -0800 (PST)
Received: from localhost ([2a09:bac1:36c0:108::1c5:146])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf7cc1fsm2212739a12.21.2026.12.16.02.23.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:23:58 -0800 (PST)
From: Murali Krishna <muralikrishna2444b@gmail.com>
To: elder@kernel.org
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	Murali Krishna <muralikrishna2444b@gmail.com>
Subject: [PATCH net v3 5/5] net: ipa: don't let init_driver_work run after QMI teardown
Date: Wed, 16 Dec 2026 15:50:31 +0530
Message-ID: <20261216102231.10232-6-muralikrishna2444b@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216102231.10232-1-muralikrishna2444b@gmail.com>
References: <20261216102231.10232-1-muralikrishna2444b@gmail.com>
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

ipa_qmi_teardown() cancels init_driver_work and then releases the client
handle. The client handle's worker keeps receiving until
qmi_handle_release() stops it, and if it handles a NEW_SERVER for the
modem's service in between, for example when a modem restart races with
ipa_remove(), ipa_client_new_server() queues init_driver_work again on
the system workqueue. Nothing cancels it after that.
qmi_handle_release() destroys only the handle's own workqueue.

The work then runs against a client handle that is being released, or
after ipa_remove() has freed struct ipa, starting with qmi_txn_init()
on the freed handle.

Moving the cancel after qmi_handle_release() isn't enough on its own,
since the work could then run while the handle is being released. Use
disable_work_sync() instead: it waits for the work like
cancel_work_sync() does, and also makes the schedule_work() in
ipa_client_new_server() a no-op from then on. ipa_qmi_setup() runs
INIT_WORK() again before it adds the lookup, so a later setup starts
with the work enabled.

The Sashiko AI review found this while reviewing an earlier version of
this series. It is build-tested only (arm64 with W=1); I have no IPA
hardware.

Fixes: 530f9216a953 ("soc: qcom: ipa: AP/modem communications")
Signed-off-by: Murali Krishna <muralikrishna2444b@gmail.com>
---
 drivers/net/ipa/ipa_qmi.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ipa/ipa_qmi.c b/drivers/net/ipa/ipa_qmi.c
index 413ba524d3cc..911af341aad0 100644
--- a/drivers/net/ipa/ipa_qmi.c
+++ b/drivers/net/ipa/ipa_qmi.c
@@ -595,7 +595,11 @@ int ipa_qmi_setup(struct ipa *ipa)
 /* Tear down IPA QMI handles */
 void ipa_qmi_teardown(struct ipa *ipa)
 {
-	cancel_work_sync(&ipa->qmi.init_driver_work);
+	/* Disable the work rather than just cancel it.  The client
+	 * handle's worker keeps running until qmi_handle_release() below,
+	 * and a NEW_SERVER it handles meanwhile would queue the work again.
+	 */
+	disable_work_sync(&ipa->qmi.init_driver_work);
 
 	qmi_handle_release(&ipa->qmi.client_handle);
 	memset(&ipa->qmi.client_handle, 0, sizeof(ipa->qmi.client_handle));
-- 
2.43.0

