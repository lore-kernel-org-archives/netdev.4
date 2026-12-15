Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797365554;
	b=Mj9NPlQ3Ya1m19DlgKBvi3ql4XryAowwhFDqD8d91s4fAxIsqfWkplhkfQpVi3nrq8fI
	 q3ZCimsC2uz5GoLiNYIBzthCSF+rfaZQOxbcQzHQgHkKsuCaI27VGQ7i87DXc43NPyduw
	 ByvyqVmvZ7KpYolzd8TgYKKaagITW0CqLZytWC97a35iK6ZhqHfup3Rv768BfxfBhlT94
	 RLnoVQwyRy4t4yTjSmwh5pfHQNLyofC9+Vlm7Hx8/0LcUyO/LxkxhAf0Kk/qwRs7Qz6Zw
	 fnpDAi/rqtYeMi0Qj3QEQsj5pjnrXHMjg9XGLZNhuPTk5MH9/AEzY3njbndHlVsWSxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797365554;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rvE1mTi7HpZlSAt9QBAMt2sIum5Qz1kUIVsgQ2hOtx8=;
	b=rozqmF5vj2vQ+WtYJPP93fswYl13AGA3/XK3pm7XhYNRnM557qoZRg6szrkSnefo7et6
	 nPZsXiKH7eZL2pNpQggsZD2CcqWlA9tQks5GGweqTXwFSM7l/McusTOXlu4763nBpB8sa
	 AIiLqjT5PTcx5ed6XqmwWfo1Dsao2pYKCwX7f1WV1C/FaLLYLbKRBdzGLkvDNM7170bsq
	 Tp5f3HViW+FZ6rs3yy9ANmRIhKwpt/EFyjuDVI2Lmkt9qDheRXShLfGMJ9dlYQ5vHVqvY
	 hEETpxvTDsu2WyCvMwaNP1+onYc99Lk+KSfTBDX8iZKJEau6tWrO6NCRcQl/WK2PdfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ikotaslabs.com;
	spf=pass smtp.mailfrom=ikotaslabs.com;
	dkim=pass header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=b6FXYV2J;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAB39606A331
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 20:12:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAB39606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=b6FXYV2J
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-cdac6d19ddaso557257a12.2
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 12:12:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ikotaslabs.com; s=google; t=1797365553; x=1797970353; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rvE1mTi7HpZlSAt9QBAMt2sIum5Qz1kUIVsgQ2hOtx8=;
        b=b6FXYV2JFOs03S9ymzAzsrFa2otwbNY7ogtxBv3odlRfvssS0KSGksH01h3e0+y/Fq
         nHwlVt9/ZB7BwNPEP9IRln71btRV/tC/DlSfs/lMYW6pOpMkqOPBhcnLIlmQAC/OuM0X
         fUVM4MYZMbVEO4PQSHW6I0S5PeNoPuXCkyWmhYFbUcnfdpTn0DQfPgt8rx2qcT2z0pcu
         7i6MVagO56QQhyCq6YLoHfhME4iGE1RPRorni6Yqqj2H75ubYwja2HdRE9V/wqcJ/vuT
         hw7pzBEJQgaNAQnwT0U5DBZXEXwvqKhMQh3PbQDHPIZt8ujaQ2hPYRnJ+dF4ZeZ7WVt6
         Hvvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797365553; x=1797970353;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rvE1mTi7HpZlSAt9QBAMt2sIum5Qz1kUIVsgQ2hOtx8=;
        b=Joe0k7dSCjEXV9dPbpoIT6vmkjA1UkdrooSpTmK7irHhhD/6SLumvyKURgZCN21g0I
         614EU09I1mvqsmEKWuG9jdXvm2fAFQGmxS0dPljLmhr2DkfDYw1K4WNaBU/BPWgiayOZ
         AWacRkTgOyvV2r1nYRSFvyVFsSQiq+WUvP4mMUMDOQQ/33RS4nYlVTvsniV4I0LXoZO8
         S8UST2gd/Z7LMrb5yzCWa5WEewfyMn9Ves4OHttcnDft3249dYIeSNRgJsfPerMxZOsM
         kVXeARuez6Y1VYRtytf3zz/MXUlNyXEZfaRbOaReuovXWgY4c+iS7QTf2V/sF41k8hWE
         P1bA==
X-Forwarded-Encrypted: i=1; AL+hErEz1M47kTd3csWaIp7zPCQZuypzDUfnS6ZgLI9UeOUOXZTdDukRD0dd6fEiNuDZlPZQyBXLjos=@vger.kernel.org
X-Gm-Message-State: AB4q+uFXH0WnWfvPTO7UgVpSCq7y3D1rj0B08VKSlTAzl3vfTV/LcqdB
	Ow6Lojx0CyyFqJpqdFKT7ziKrFELKj5IDp41MxPONk6aqcJQ2K/Eq3v9MZ0pKfhoxAel
X-Gm-Gg: AZFdTZeEn5lqIiJ3YFeXN/XCmNZVobx5TAQJ5QPrxzblZxsyKABuNybqLpeSfwPuefi
	dANdv5yTabbIZ++UpGTQgyP5BJxS4mvgoUXqZWFF+1RqCgTIgB0fM2MZ5bnYnCo0efxjwcMYaWk
	4m5nJsYyGJ1xof9zHZYq0o/Me8fX7dbfg8cOhBt4ZKRF+Tj8AW5bEh2JtS6yXjZ5Lf37yObwM/U
	c8w9U16ZTgxLJ9wkSZl4SphJLQrouyqh15oTMcwzpLrnIsKLF5jkhhlX5nq0WP2eCRCbxyNZ1Cn
	R0Wp4fKq4GTAmu+qNsz0aImwcfamgzDzYS/V/0pE7Io2D7QoCHsyWntLLK0QDsZu1dIUqPJUHKn
	Q/d8NZqDjnd8OgqGQvvY+WDCsrZo87D4fzDdli7ObLOBzBaLgZ24a+rUMyuUnNMRA2fdbprd/9q
	zCa1ckdrqsRlixmRlf7yMiGiMoQkSHTD8IAxIsD5coHl9DMQHz6hmIhnWYEibBXbyn8dCoBsgmH
	8e0wyw26IVW1BpkBxlNP6biE6Oq4Mmxa+oN3ailwtO4bwom5SPzQEWqoQAfnWlEA/5HXNuZLf94
	MZvP7NJZwFB19hOY3G8MMMjJ+jlATkMJm/ugwaWYV6/FC6omBNHN+XFQCuw7sTvs5HfXK3hySff
	CB8Wk1uKHyKNsGFrjriIssVCgqZsOcu9KLPZAikT0LhHR5vuXWDL/PMGs6QBJdbo+tNMiaOqHek
	ujH7DPLg8EAG4=
X-Received: by 2002:a05:6a21:8281:b0:424:d0bf:e02d with SMTP id adf61e73a8af0-4282fd08d07mr412474637.19.1797365553124;
        Tue, 15 Dec 2026 12:12:33 -0800 (PST)
Received: from gx81.localdomain ([240b:11:99c0:1c00:9e6b:ff:fe84:e26e])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3da589ae3sm268413a12.0.2026.12.15.12.12.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:12:32 -0800 (PST)
From: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>
To: sgarzare@redhat.com
Cc: bobbyeshleman@meta.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org,
	arseny.krasnov@kaspersky.com,
	yudai@ikotaslabs.com,
	satoki@ikotaslabs.com
Subject: [PATCH net v2 1/3] vsock: avoid narrowing the receive queue length to int
Date: Wed, 16 Dec 2026 05:11:41 +0900
Message-ID: <20261215201143.1215653-2-ryosuke@ikotaslabs.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261215201143.1215653-1-ryosuke@ikotaslabs.com>
References: <20261215201143.1215653-1-ryosuke@ikotaslabs.com>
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

Virtio stream sockets can queue more than INT_MAX bytes.
vsock_connectible_has_data() returns an s64, but
vsock_connectible_wait_data() returns the count as an int. A positive
count can therefore become negative, which both callers interpret as an
error.

On hardened-v1-7.2-rc5 with 2,147,549,184 bytes queued, a one-byte
MSG_PEEK returned -2147418112 before this change and 1 after it.

Neither caller needs the byte count. Return 1 when data is available and
preserve the existing zero and -ENOMEM cases.

Found in an LLM-assisted review of the vsock code for kernelCTF.

Fixes: b3f7fd54881b ("af_vsock: separate wait data loop")
Signed-off-by: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>
---
 net/vmw_vsock/af_vsock.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/vmw_vsock/af_vsock.c b/net/vmw_vsock/af_vsock.c
index 782bcb2eb956..360e1c3d4fae 100644
--- a/net/vmw_vsock/af_vsock.c
+++ b/net/vmw_vsock/af_vsock.c
@@ -2480,7 +2480,7 @@ static int vsock_connectible_wait_data(struct sock *sk,
 	if (data < 0)
 		return -ENOMEM;
 
-	return data;
+	return data > 0;
 }
 
 static int __vsock_stream_recvmsg(struct sock *sk, struct msghdr *msg,
