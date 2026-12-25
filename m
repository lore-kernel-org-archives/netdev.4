Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798224127;
	b=QFncjZw0n3BuUvIpQCLpf5L68hHD5oIIN0trHJOTh9G8o+v2OBsGbnfP+DEKdwhHV0sC
	 uN67MfJPstPisofIBpR7ZkqIfeuTl8/XQHkdHkUDPEdR3j4ttfKbJRJcW4/G9O3gG6NcQ
	 rt4VFeG62u0WPU4PZ+Pj0ry3GTvR/Nn6jZFEQhxw8A6P8128sCGNA9+ez8raBQSZlW5NU
	 ywOepzsQrr5IKerWXx/2eIMCe6U1YyIR3ZBKeTy1/V95UHEDR24fwJg9BQjq229nMargl
	 nE3E9gktEC3yCk0M0gIMm0uswKo4/MiFKzUnoG2avITXh/hke4fe98b8lifMVwvYnuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798224127;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZLeJvJnqf34BAZ9NknXDFTIwZxlnPh3BjB9cZ64NZDs=;
	b=cSNL/Yh0PMuMfTlxhuJh+kVrxs0ANnIWvalHWc0aisdlLewZvxAsf9rJ9u2UrDxyVpRW
	 bTa5SBfhmIIQwB12UCkgrITFC8VTbqo4cxWljUtuBIb929jzqYGGMGniHQ4jsggEthlyQ
	 Q541rbDyqtjtdHB+Ha4ZHlm+z1ZzcKO0shsIt5vvh2HyjBz16U7dPSWSO+SVs6Wk7htYS
	 f2RqpeYrKK8Mdiaxxlqei1tJEbGclBqmAk4b+FOHZJxsUvMRyNbwIC5iH0L6RrHgc1LxN
	 3TjAlNoI+iZSdKyFmOSDwKqMpwXvl7nq4LIm4Rp3w5jKsHLZOeCiu001QkiMLXkeQVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0RKepfR+;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54704606A31F
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 18:42:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54704606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0RKepfR+
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso3257447f8f.1
        for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 10:42:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798224126; x=1798828926; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZLeJvJnqf34BAZ9NknXDFTIwZxlnPh3BjB9cZ64NZDs=;
        b=0RKepfR+rCxJjgogMvGOum97btEIAJ+Q0sRaicPVyLM8Fu/eRqU6L6iH76tU2DPMsd
         8X93kUDhGiL+3gWO/jepN0dmcP/S6l147Zu2azDnSWMeJNP89ejykUhvsIZtHATJAlie
         EWVomfMetGfp4rwwd7WgfflsCsPd84eDxbIkoZIouBrecbQT0+AWH4UtqRLy2YI43Gsh
         onLlX2iShOAzUDjxNRK8DI6ZpZK0OxvZtnildDv5N77ky4EeOpCGpGRSHaVapmj4b61b
         twkiGh2rIkCMgdaS9b9xAt2noYxfnG5gVXfAUJxXD9xbqwMM/wD9wYeJd7aomQw4rk8d
         spOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798224126; x=1798828926;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZLeJvJnqf34BAZ9NknXDFTIwZxlnPh3BjB9cZ64NZDs=;
        b=2nmS1ux8JB/iV33UkUIVIB4bAyoqNzQsKZoGoV9u8QN9OyeQPRvXM40Qy5NW+K4Tns
         txRnl5yxzVs2MwATsI4XsXOPvbb9XVBndfVmQ4vjaH385DcQzHdfne6puEGm4j3yFu1r
         YrF8QqxweHbcNkSANLxwTF1NkBp5MNkoaY7LP2dRdkrUIbr6I8ZLE3TQChghYEg5j278
         dHUPlG8qGNS+mYsJuAQTceT/Oqgc1w9j2zc0gyHiUGsRUz4q9sl1h/g4OM708Q6CVCuf
         +zgaBoVx3ap6h4SXTi6BKPLD1RlrEEHhF9BWusm9yyv5Jsge+78qHYvpAwHGjgzi9Flh
         CllA==
X-Gm-Message-State: AB4q+uE2ObdEWumcNiqWd/M8y57RJNpHZfxCueEkUudf8RoTcjQPaVsW
	hzQ6HtqG0N/LpLmZTE9gl0S4STbH+lC3bZo/LuPfZe061NrUxmGf51FEwiuNfOlI4a8=
X-Gm-Gg: AZFdTZfPhT9aVvklDV3X/EGdStDxt45VM1jmhDAh8j4mWXZJPJS/nSuY69BFxmK1YZI
	iAHi4y/TtR0d8derAcsu51byQ20q1zOgJA7x87AYOK6GVhlclzOmAkfr8DrXZjkwp5IiBfR6it6
	jY9BU9HqbltYRk/2FHMKB+fKBmXhEJyuO5hK5MeEJKLt83WbqzNfNyB5cHlSAWB+0JfdHQToJgB
	l4XdbkXB6PbHRYtwDcnv1De4KRFoLVSqf+1XqwMf2BnO19VWGbZTsEav+7No/5pYEBeXG//e++/
	3Ofkefnaeplo25ASEdLolDu/vYrzL8B/ury4ujzdC8kImSTKTJGbU2Rtjo8RUjfVBfPS/Wnx11d
	q4YWUMPjeD6eaSPHjCpmfomwAZMZqJJl/K6Q46bTTKEdkNOdKK10pYHAvbzKdpJL3+kXK3mk0qS
	pJETP5YH2LWKMwrBMDrN6n/A1WgS5X2ZPK2z3pEkQtfefwlOL/LVznXCcTfu695LNvrn+L25AOT
	zd6VSXyLvqkAGMC5rOATy/0m9U2EKU+Li9nr9HfXgnbBLyh7YziI8ItoBT7y3kdsxwsh+Mh5qDw
	MaUKvd2mPhbABVIiJiJk7PJUKB2lv5byBmqVn0/TuKBB8zP+3h4R4DuMPSXJgA83VJ2V9To203r
	K02pz8VdZOe8sSBly8PZPxasAbYwy2X/hy5bG/Fmzk4knUAIi9ZrE8g8=
X-Received: by 2002:a05:6000:61e:b0:48e:2108:4d28 with SMTP id ffacd0b85a97d-4effee7c914mr19826363f8f.13.1798224125738;
        Fri, 25 Dec 2026 10:42:05 -0800 (PST)
Received: from kube-dc-bastion.. (static.47.218.99.88.clients.your-server.de. [88.99.218.47])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f134464036sm22541521f8f.10.2026.12.25.10.42.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 10:42:05 -0800 (PST)
From: Bohdan Tsap <bohdaq@gmail.com>
To: netdev@vger.kernel.org
Cc: john.fastabend@gmail.com,
	kuba@kernel.org,
	sd@queasysnail.net,
	davem@davemloft.net,
	edumazet@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	shuah@kernel.org,
	dickson.wu@certik.com,
	linux-kselftest@vger.kernel.org,
	Bohdan Tsap <bohdaq@gmail.com>
Subject: [RFC net-next 2/2] selftests: tls: check that close() sends data queued with MSG_MORE
Date: Fri, 25 Dec 2026 19:41:43 +0100
Message-ID: <20261225184143.1976951-3-bohdaq@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261225184143.1976951-1-bohdaq@gmail.com>
References: <20261225184143.1976951-1-bohdaq@gmail.com>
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

Send data with MSG_MORE, close the socket and expect the peer to
receive it, as plain TCP does.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Bohdan Tsap <bohdaq@gmail.com>
---
 tools/testing/selftests/net/tls.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/tools/testing/selftests/net/tls.c b/tools/testing/selftests/net/tls.c
index 59e403b5f12c..8dde31d93ad6 100644
--- a/tools/testing/selftests/net/tls.c
+++ b/tools/testing/selftests/net/tls.c
@@ -1778,6 +1778,21 @@ TEST_F(tls, shutdown_unsent)
 	shutdown(self->cfd, SHUT_RDWR);
 }
 
+TEST_F(tls, close_unsent)
+{
+	char const *test_str = "test_read";
+	int send_len = 10;
+	char buf[10];
+
+	EXPECT_EQ(send(self->fd, test_str, send_len, MSG_MORE), send_len);
+	EXPECT_EQ(close(self->fd), 0);
+	self->fd = -1;
+
+	EXPECT_EQ(recv(self->cfd, buf, send_len, MSG_WAITALL), send_len);
+	EXPECT_EQ(memcmp(buf, test_str, send_len), 0);
+	EXPECT_EQ(recv(self->cfd, buf, 1, 0), 0);
+}
+
 TEST_F(tls, shutdown_reuse)
 {
 	struct sockaddr_in addr;
-- 
2.43.0

