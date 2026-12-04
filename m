Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796364737;
	b=KfX7p9foMQRB+RjsM9q2AmLIrr1ERJL4MoMlV8oGE4Jfgb2nYrm/NNufQCDjw0lbrmiU
	 3LwKD7N0nkbDdmZt1l8oQWvVOByHH5x1TZBaq+y9auWOLbQEt0bVxoyhsAzwKrrcgR9yv
	 9KLiSjy84jIpOnvyk7eRsppDStf/ya5Fnertz95N8guUYlk8o4LLb+B3CCffqavbymTCa
	 XqgL8UYNQLLpEWz/MchQT7tB9vjLzxH+EnmbSc9h2XhvKSXW/1b/ge2u/kkwOCOt/3Syo
	 DbNCsqTNrMJnZci87AEQQtDdg7wAR6ra2+NFs3vQCtY361bfS9uakpPm2uyhG0GxVwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364737;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+/YlR42i4Q4hmLqFoFK3Nst8oPnT9hzYVepwJxOaYOE=;
	b=F1AiQkw6+4WN+qGIurzdSHoVZ5F6z+Rk0fj3cXUP/84V6eujFeEUeIz7dZuz+UQBAZ7C
	 oINPPSLyd31BZA6jdcIDayYUxP541ov8qAteodtOVoYigtkiEGtPN3jrRxzezy0aUqjkP
	 95NhVcRND+gidGvTUozTeIH/tmwuXs9wmhVZj8FPfTiHddCnakb7oJPGMEyMwaen+ZPKZ
	 HDZT2knbeo0Du+U6KBhwWBZW/GAI+JpVPEHcvIQHH1Qx4ulrcQSBdbGUzwHcafKRu+UtJ
	 PKjJ/wWuPycOOyaCjoEFUblxa/gBGQuEnaabMxfEnyyLcQlUxPfYRMSgBJmXbLn7s7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AFqgtUJx;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2624606A322
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 06:12:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2624606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AFqgtUJx
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b546061d58so1410529c88.1
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 22:12:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796364736; x=1796969536; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+/YlR42i4Q4hmLqFoFK3Nst8oPnT9hzYVepwJxOaYOE=;
        b=AFqgtUJx3raFJMLAYcvwfRN1cFauEoNy8CMSxTGffqdwuoVt0eJADZgcczjgIiP/9j
         zFokFBIT7Et3pYK1RvD0Wzby9ex3IpWkjwnd/Wf8poEzUbgwPi72DxTbECSIqjR6REZB
         p5vKaaunn+VpY5mnyu15Y2A9TwxJWSYxqjaJSdC2I4frv4GX/U9I8X8i4/uJyTiLi5hH
         ccmGaUiiElDcOiZ7VO8p++1P1eD8kEsMWv5I+7pSf1qNXe0dRwOc+WOAFVXGIlm4BTjU
         bkoUUq6+9SRHm6Eoop81tbUmGVE+cOI8Tba1UF5PfQGQMiWqrsbDw1ZFz9gcpAnWh+s/
         c1SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796364736; x=1796969536;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+/YlR42i4Q4hmLqFoFK3Nst8oPnT9hzYVepwJxOaYOE=;
        b=mVur8mAwoMpGqP5cSLbF2pIpr5aJlIXOV2y8x7u86wh3wjGfJ97/CbDxqC0aG61QEL
         jpvsHwjhtKUJe8t1/wqpLkGcD4QKlAUbBk6a99C9eQxv0xWgzowXtKMyFYXUSSaiXLOc
         EMM3x4BgXXXZDxKPeJakAk9FPI53yhC+JNeSp1ZN4C8sM2u8lJJ1UiMG9aS/ntt/UMJ5
         cmqS3uOITTqvMilpbCoqYoDPZbkLgMw1KAYn/yLHtEAyuxbzj2OqTj9Ohc3kRBiE61Kh
         8jjJXbIcpP/IiWPHDz6Id6gn7hAbOOfLktFa6F7MKwx4zY11696sbrjlsOtDMCgRmcRP
         yI2A==
X-Forwarded-Encrypted: i=1; AL+hErEJgbZcyO895o21J417zW1wdmlDS/8q4z3Q28XMXUhgfMfL4bAOVTyABeOcQ27WIfnp56Ka9ts=@vger.kernel.org
X-Gm-Message-State: APuU4Z+/8olHkO8sAFuBvXexxNKl4l6LqbvVOmdWkln9cdFFApvZ4DBe
	IMUByjqP1P1C5H9aMXVaJXeTpRPdLb3nE5T/CWCrmI5yd82Rnyecx3HN
X-Gm-Gg: AZFdTZfLASSD9go7hOLg6Ii2NcyjtfZcrYe43u6Fb2GxUsYV0vJvmJ6yVxlxwka1KR4
	5sc8eTBGmBwQXQY71ZZlBJKj0D/lAtJ935SJ67pf1MCH32lkcY7zubxFf03Gdn9GU1rvBHeO2tn
	VksMRH40kvduLoqic1GvbYra2F0vRmkZZY8f6qM0gcJVPYxR3ol5cLQt0hDDoT4mnbx7FV61Qe0
	R9u/nvpNQwbp9b+u09NSMx6ZKujsdBOnrY/yHovxAKLEOOJS0HYpj21Qkf34v2hhFTQ7PNi2OMC
	NoJ5OviuIJhvA+k8bgR8mQmhrLI/n3mcy2yqXT2bDqfLp05B7DcTZVo6zPbn3BREtAjf/azVW6J
	rBD5ou6RpWa4prglA2XhQ+jVgYrLfv1kL5oNsjWnSjXabFxlhYKUDod+1bov7Zp0DpQdCxXcvuM
	PPebwlO+If2b6A20AJS8kmtan66bA94id+yB2DkPC9WGlkKzVcPHOwK1Q0dg6NLrvtM2U2nymLx
	Dk8+xSuvW2DWRVeFT/e4FPYgZPFnC43vHHvSX7hLPSQyH25wgXyWCL98PEXHdWvFaLh0A83sl87
	nhdijZx9pDJtGNCOkYCl9Ap2/tQ7VcQoR/Qd7Ntebc1yOxUvmJOFGsfch7Jrtrwg
X-Received: by 2002:a05:701a:cc95:20b0:1b5:b713:5863 with SMTP id a92af1059eb24-1b5d70f9515mr1158991c88.20.1796364735815;
        Thu, 03 Dec 2026 22:12:15 -0800 (PST)
Received: from cps-manycore-1 ([147.46.174.222])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6323d8esm4721668c88.0.2026.12.03.22.12.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 22:12:15 -0800 (PST)
From: Sechang Lim <rhkrqnwk98@gmail.com>
To: bpf@vger.kernel.org,
	netdev@vger.kernel.org
Cc: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	martin.lau@linux.dev,
	john.fastabend@gmail.com,
	jakub@cloudflare.com,
	jiayuan.chen@linux.dev,
	sd@queasysnail.net,
	kuba@kernel.org,
	edumazet@kernel.org,
	ncardwell@google.com,
	kuniyu@google.com,
	pabeni@redhat.com,
	davem@davemloft.net,
	horms@kernel.org,
	willemb@google.com,
	eddyz87@gmail.com,
	memxor@gmail.com,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev
Subject: [PATCH bpf v2 2/2] selftests/bpf: Expect TCP_ULP to fail on a socket in a sockmap
Date: Fri,  4 Dec 2026 06:11:02 +0000
Message-ID: <20261204061110.1929596-3-rhkrqnwk98@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204061110.1929596-1-rhkrqnwk98@gmail.com>
References: <20261204061110.1929596-1-rhkrqnwk98@gmail.com>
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

setsockopt(TCP_ULP) now fails on a socket in a sockmap. Check that
instead of setsockopt(TLS_TX).

Suggested-by: Alexei Starovoitov <ast@kernel.org>
Signed-off-by: Sechang Lim <rhkrqnwk98@gmail.com>
---
 .../selftests/bpf/prog_tests/sockmap_ktls.c        | 14 +-------------
 1 file changed, 1 insertion(+), 13 deletions(-)

diff --git a/tools/testing/selftests/bpf/prog_tests/sockmap_ktls.c b/tools/testing/selftests/bpf/prog_tests/sockmap_ktls.c
index 34737e8df6ea..749b41b743df 100644
--- a/tools/testing/selftests/bpf/prog_tests/sockmap_ktls.c
+++ b/tools/testing/selftests/bpf/prog_tests/sockmap_ktls.c
@@ -118,12 +118,6 @@ static void test_sockmap_ktls_update_fails_when_sock_has_ulp(int family, int map
 
 static void test_sockmap_ktls_enable_fails_when_in_sockmap(int family, int map)
 {
-	struct tls12_crypto_info_aes_gcm_128 crypto = {
-		.info = {
-			.version     = TLS_1_2_VERSION,
-			.cipher_type = TLS_CIPHER_AES_GCM_128,
-		},
-	};
 	struct sockaddr_storage addr = {};
 	socklen_t len = sizeof(addr);
 	struct sockaddr_in6 *v6;
@@ -165,14 +159,8 @@ static void test_sockmap_ktls_enable_fails_when_in_sockmap(int family, int map)
 	if (!ASSERT_OK(err, "sockmap update elem"))
 		goto close;
 
-	/* Installing the TLS ULP is allowed, it does not touch the datapath. */
 	err = setsockopt(s, IPPROTO_TCP, TCP_ULP, "tls", strlen("tls"));
-	if (!ASSERT_OK(err, "setsockopt(TCP_ULP)"))
-		goto close;
-
-	/* Enabling the TLS crypto datapath must be rejected. */
-	err = setsockopt(s, SOL_TLS, TLS_TX, &crypto, sizeof(crypto));
-	ASSERT_ERR(err, "setsockopt(TLS_TX)");
+	ASSERT_ERR(err, "setsockopt(TCP_ULP)");
 
 close:
 	close(s);
-- 
2.56.1

