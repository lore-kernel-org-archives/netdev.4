Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797883830;
	b=S7clHdGfdrDpyaR97xJlCPraA7HvSyWnX0UFEhuZWX0lDqLbVk1e0Xaw0I6+inK5WLeB
	 7hUWLDxnXP0r206r5fFGVeAIrx4xHSXIscle0Ov+GV8zEM4uXFkCZzIkrqFKWdL2ryYTD
	 hTorZ8Rcri/yCJ6RI+SVpSc8UMYwb/zDvA/emA1FPJSsXbzDzyeu6l8nGZhmt2EWXrg5x
	 MZ3gLaJWw5pP6ThBtHvknIg3ORw7G43fPbzn/wdS8yjvosMqix7S1t7QEofwoSNhwUqhY
	 YxAmx7os/awsaKU6PaoTt/x8EO+Lj1iH6ENZZtrmbHjs7XueAMumkTfqyJIpkU1yfGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797883830;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NMKArX6SmUXTbKmh6mRyYrei+WnQS/4EhUtplU/Lqgo=;
	b=FH+TyD+oBstzCkMVyh4/1Z7xrkQ7WkcraZkAziuvXC2U1o3M5F3j202irPwooM1TXEnz
	 Pj+Nm9fzI59A14RpNgoDe7kZqPSIi7O5mWTvje3ssjkaFSvs/AnHq/xM2nWpVCtHL9xrl
	 iKOc9mSXkPzQdLwc7YRbKyfIPoirxgzz5+wt89PgnghA7XWaLOZ4PRHMlCr3qDTo6/tC0
	 ZHp3B/Dmx5hyBl5opcfOPmbDBxqNlv+2WUqOhd5mwvvMtjRHYaMaic9i/G8wPb3u06W29
	 ZdfOb/QQ3ksQnd+8OcgFvrJQ6gFU+GnlZr8KQUfBsjGQNEZ+hJZjTmXeZqAWCiOqFPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=apHjHFWE;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19821606A33D
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 20:10:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19821606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=apHjHFWE
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f76bb5e893so912235ad.2
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 12:10:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797883829; x=1798488629; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NMKArX6SmUXTbKmh6mRyYrei+WnQS/4EhUtplU/Lqgo=;
        b=apHjHFWEiyNfZ/GZv2QSiKdWY6wsrJ5SLYN6ieOgZq1M2iiA7E51n5iYqRAK2H+bWs
         LI3MVD/MSUgd9TPcZwXBtkL+cttzuAZACTixxJ+hzBZ14HFmEBxeMJOcxvOWu3UidFFQ
         E/zgWamYUcdn5lkIlpslSjRLH0yYEECgDLxoK+eWSzst4VQR23Wnh0Ji7XGyEGSXkqbx
         yCcOih+qwr50jp0vu/un6Z6Er54ElP8tCr97LK1ZN7tor+0P1rObU9aH/OZ5XeaitvtV
         fnw4ckXAW0QkQuLSxytT7cRgQxhHxtJRNOiker67ByyWOM54DI/3lEWpBZSqKMt+qWUR
         wg9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797883829; x=1798488629;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NMKArX6SmUXTbKmh6mRyYrei+WnQS/4EhUtplU/Lqgo=;
        b=NFsn8R4mN61Bnebdj0UzNfQ8iPA3lTO15JkqSr2WzXm3NFmbxaSdtjPShlJd6aj+5S
         PAWP38pU4h53WQInm7wR4lvyri2XNsfwT5QtYAIZwTaHa7ptYVb2mFJhFFZWehfIpyx2
         hxKF1w6wwxoItD8ZpzElKuuoRLDYDV4UGkSv0rM+sonTWBP9Tup++fptKmKbTQG0dAmc
         9rQymJo73E5mU0iTkWMUQE62Vdj9ZJvLflXSLri3lYEH1hlLV8sU2+Q5TRSuHdKAJfqk
         JVgEro/HhLWIYaAoqDMxaFKNbrtQscgOAA75QpJALZ0f9DRf/9Sn485CWCZ4QJRMBvpd
         aukw==
X-Gm-Message-State: AB4q+uF81UhaG02YO0ofsQsyVfvmkkweOuBIPAdxsJ1Av2BAIvYx7HQE
	zYmZdApDFtvm6Zu1NvFrsgy6KzakRWY+wpLHNTIirrMpF804mh+ZzktQR/+B0yN9UK4tNCZiV54
	FEm+phK8=
X-Gm-Gg: AZFdTZfvtEjVryThfk/95Zh4WKGA7fChxuvLAqqh4vMBdMlJVte0+/GklA1XmcmXv9t
	kJXKaB/c060aa0YSah2TE7YbN6Wxm5UYYrgXrnw/+e60Uvee1By/2XBW+TeaWhzBVxOlRb0TYxN
	H9dpykSDNwLfxl107mB7zgXV+AZ/CaQGZ4tQ/tEhG3NivUGyoTxcUtcETTbv7/IDU8lyqi0XmVQ
	H1xOm4kOHEnR+4jev4BxtBvnADknqqnVlFBTR2hyKaKeEBGdc+61X9cJN4X2O0meAsU2blNVQxG
	U4hPS0xKzbBSDHhEQdYOA4h2sqclBdwFgAxYmT0RTb/O7wp0FZfEMmbqAPof3EkptWE2rOXn4Go
	rcu0Rg0uizFUWdYIL68Ha87eIr7x3RLlMEqqvBtRnIePePjxd9zC+tO/sIYXiaVYlC5SxlprBmb
	y6J3khRqhfNlCUvIDquwqMYXMwtkyhj2NJcIsMkBKM9gWzhibU/O5G9GO1ELEiScGdcrubK3m2m
	4U3Kv++UfEI7R5xHel44zDi+Qay6HU1i0y/w7enh8YMMl37W3qOJ2DtN084YBaWrzzpWSywuFJC
	2udJm+gCjguOym0LGW3fibsyZjmAm1cHfPRx4rXyekFPhnTornzPy9aqP/Tv+dc5C29pwuSpG/Z
	PYTf75vi7HG5v6A==
X-Received: by 2002:a17:902:dac5:b0:2f7:1d68:7972 with SMTP id d9443c01a7336-2f71d687e19mr41324895ad.21.1797883828735;
        Mon, 21 Dec 2026 12:10:28 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f75509fb9bsm18834235ad.34.2026.12.21.12.10.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 12:10:28 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH iproute2 5/7] man: tc.8: document -Version and -help
Date: Mon, 21 Dec 2026 12:09:18 -0800
Message-ID: <20261221201021.409664-6-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221201021.409664-1-stephen@networkplumber.org>
References: <20261221201021.409664-1-stephen@networkplumber.org>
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

Neither option appeared in the man page although both are parsed.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 man/man8/tc.8 | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/man/man8/tc.8 b/man/man8/tc.8
index 7ad84de4..724edf42 100644
--- a/man/man8/tc.8
+++ b/man/man8/tc.8
@@ -121,6 +121,7 @@ tc \- show / manipulate traffic control settings
 .P
 .ti 8
 .IR OPTIONS " := {"
+\fB[ -V\fR[\fIersion\fR] \fB] \fR| \fB[ -h\fR[\fIelp\fR] \fB] \fR|
 \fB[ -force ] \fR|
 \fB[ -b\fR[\fIatch\fR] \fIfilename\fR \fB] \fR|
 \fB[ \fB-n\fR[\fIetns\fR] name \fB] \fR|
@@ -683,6 +684,16 @@ format and contain netlink messages.
 
 .SH OPTIONS
 
+.TP
+.BR "\-V" , " \-Version"
+print the version of the
+.B tc
+utility and exit.
+
+.TP
+.BR "\-h" , " \-help"
+print usage and exit.
+
 .TP
 .BR "\-b", " \-batch " <FILENAME>
 read commands from provided file and invoke them. Use
-- 
2.53.0

