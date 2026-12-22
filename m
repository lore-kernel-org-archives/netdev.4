Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797925788;
	b=Zj0bd1bq/svFRWAqeYkZqXOZN/18hgJDD2UZ7nWhbzsv5Tgll0edIkLAveqkGbYmPl8T
	 ZIqo+IX1hF/dc2jwcbDPKgZKXzav7rSdB9Bh5v9cXBHGjpOJ78bnZbT9ktO2gdp2sBkku
	 zhFgfuu/zdynKomP9ug/KCDOw5qW2xfJzykVprckQW4QFjQ31w8qgvsCLu9o26bOwVMsq
	 SFqYlZw7BHfIXIRK1wTkp2jwV27crUOVuzE8RHEcKtVm+vOVuTmsgO1msheDTfnSFfkjC
	 ud2tniaC16n6/SOn5C5nZzsKXTE2gYe9bBFn3Yd/w3S+dsTlsgjhmW/d56UAUIv9O+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797925788;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=4UggaJ+hIkT6zSkH2Py4WzXIe4MQ0Ec2MQLF34MZGrvCnXOd71TdWJysSjIOm3AvFaqu
	 BuVF89Y57DODbTHsAwNYNaH9REFxEBoUIuHQSo+J4QLql1fZfDO//lsuJDFgVGOQYM+Za
	 /zJe6TJ+iINxqMbSLTsEIRDq7rr1B6ujP8HNwLXfLZAhVpB7ve6vnTv4hQxSMwZSXMBbV
	 60JEvWp9oDm2a35yxN6r6iHZRD81GkEEgPli8wZmQ5+1X8G7Ou7DaMSVjcGaxfqcMOPzF
	 2PlvDXuAl+syzYo3QyIhxo9ZQiw0+PR5kL8o8WBPmOi3UbthuUJp96YHoQ0fZz5887Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B00EQ0dO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B42B3606A681
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 07:49:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B00EQ0dO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E13BA1F000D9;
	Tue, 22 Dec 2026 07:49:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797925788;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=B00EQ0dOh4anD3uwN4vTWOyaD2FPcHb7qIRcafFtSg0YlUZNhb+16ULbNgql37SqZ
	 voxj8EJL8rs/hYzfbpujIsxlLEA50VpAOIH0cHFitUfdTadDn5dksl/RucMnFuJF4Q
	 7uZy0X/+WrIDrFtA4XdM6vKT0prrWj7bQOkAchvNAha0xhNgugueV4WNi3A5npBNNu
	 QLVYtaFUIHAPz/EY7FMAZNAwers6xgIfLQRMWOmRLNgPJ3XtEy2y3vUoUaa/IOYoZs
	 DZBDYCnr/XideLK2h69htIYvcWp9S7kX+ucr2G2GoyaEYy3PsFcyAN8nq9Z/3E8e1v
	 MlUWEvp91Tw6A==
From: netdev-bot+sinfo@kernel.org
To: Syh-Xiong <1850029304@qq.com>
Cc: ap420073@gmail.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org
Subject: Re: [PATCH] amt: fix TOCTOU use-after-free in amt_err_lookup()
Date: Tue, 22 Dec 2026 07:49:47 +0000
Message-ID: <179792578742.3287.16835404284654091567@kernel.org>
In-Reply-To: <tencent_2F39F671005799059C7E934F21B79F927007@qq.com>
References: <tencent_2F39F671005799059C7E934F21B79F927007@qq.com>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
