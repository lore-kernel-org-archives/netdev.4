Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796956071;
	b=afT0NOVmH3wrV+kLnJslBlqK6G/4VbJq7y0iW9q5xvk8tItM5G/1Df6C5ypl6JcpgP9X
	 5ida5HX5T0HeXsHHPEdqJ7ITctxyzjAmCoDIu3WoT2XySN+ATt2DMW3jcc+Mtc7w4B6hM
	 sEr8urPhdLD3rQQT5O/m9IAiv2m/nvZ6kQ5i68N4cHgFf93lot4+Lpvo6EFThZvop2Ecm
	 VHmy51BO7LTW6ttPFahrgvwMH2uIwCokV/bpwZSSI6fOsF8+hCjoqw+2bD2TLZWl5So7K
	 /bAJH8TqwLdKqO9+20yxR9JEX0oFIzldNf8W0Z6e6EIVKbQYCTUX5is9hbwThevJBxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796956071;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rlYT3C2F27MbclrpjKr+s9xrpClfKvWfQeabrqPKouw=;
	b=dxQ/hDFbcpeoJOvqrkGjIuTDIuYzq2/eHSlwnrfNE54X//9HjqyM1wg+7hJdkw3auejP
	 SLjeNm9bpTvo9WMx2xA2KqsYvY3a0ozkZt15OWElrj9AZ5kU0RY56apBg/K0HL7NuWhwO
	 FmRZUVZ2n+XCQFM2j7Phe8ijkbJNjCLwFiAEwKSlA90ahYOtjph5s/GrZJNX4455KCScH
	 ezZULDCOAq1oKyBF+jHxTUEBF6TQQz8Fo6k+0WoXia+lvQ/ITb4CRD5D5NKRt9rNU0kM2
	 S37+XTPPfq82fHl0N/gXPvwKEEU1gnhojXIq0drtfXdAYA6MFxeLtEoURQjuL90P5OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R5kYvl4p;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E68A2606A31A
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 02:27:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E68A2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R5kYvl4p
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f47b6d9f93so2705345ad.1
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 18:27:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796956070; x=1797560870; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rlYT3C2F27MbclrpjKr+s9xrpClfKvWfQeabrqPKouw=;
        b=R5kYvl4pqwuYqI/1Qc1mfEB7CUn8yPe37I7jrb5E4tFJ7oR0y4+mLGnYv6lTsQCbWa
         WyN0XS1I4ZNnYb+pm2qQi6+IL0v3lCb/AutHWzh9X1kWKm/1SJALE16AE7RyWzF8gql9
         fhRGx/axk2cFuQI69qANrrbDLOWHYqC6ay+t41zc5vNnZTqckoMIdL8h8bgO4RF8bC1b
         RG2G+CQsV1hylqFburBBAZNkrdvkhUi541ifLI9TNf09SfCYonfaHjd8jhEyOHBKU7Lt
         ZzUiKqGLjefXEdIQoUt2uDdsKjUdr5vHZWrFioBr62X7NpZNINLSKY2S+TstKsoyXOE+
         B7GQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796956070; x=1797560870;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rlYT3C2F27MbclrpjKr+s9xrpClfKvWfQeabrqPKouw=;
        b=A4sNXDNEy0dbxeF2wlJuxADbXVa3nI9DvHT5bcysVNV67QcrjttucWxXFx49sLniHL
         mpHDN6jMwarNYx6FNW22wuBqksxdcafk1bma+ZzQhY+Duyj5XrnGQuOusn0IPN+dml7g
         1dDbN2bjFLr26IoVMLG4akMAsGCWh7TF9N/66ORLXpvyL+7pQVJ56f5RyNQ6MD5ZnPST
         qLaOMGBu1yaio7d3RwRFs2rynGOufYv2w+19LLxwy7D+/FmfzEAML3vdF3C1VOFdFcb/
         u3Y4XnJWFrrYIMWpDG4eF1hPA4VpSCSvuM6RRsfePPoIhE12Ld5kdyrZ6Ns8jOQ/BmpT
         Z30w==
X-Forwarded-Encrypted: i=1; AL+hErEw0qRzIi2o1kghHglRVr8dbDfqtj7jM83dV5eKEvJxqIosLlOg3eVlDPZaLQ/3boYvlfpfnWI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHB15RxVIo8ce9j6xH+j4PcHdCiwpAtoHL07GV9OfEGyc1mNpzl
	RmzlXuiWCh2lox4OZUP6o0VYjDHbs7WuKv30qVt82VUl79dqFXrRXRnJX8nDRQ==
X-Gm-Gg: AZFdTZdTQ0eOQUbvZHQBVS2yH8vO9nODsGrLWT5uDjs2UDf1NjI7aQ/ntvFLFwxhcVL
	gxpkSqw5kZdKBiqLMdrsxFM7/G9yR5prQhjLSibPr86pQXF3OW87f48i39luTRzethcbr/e+9YJ
	qBQ9awHfWvvb2l6MrcU7t6lUTg7msOMO8vIccoRE0uiYnOfqx9+2y9fPpvdku5P4f6dkUSIdXcP
	1QMiJafrw0mrbXE1XvX2zsW/NNZ2qXHL0bb+kKlthE5QrqF8TX2JJ+fUwKCkmaHAqN3uwtGm/iw
	bsEYKVkBLSDk0mQKMt+aNVMP4ebZ1iIntic1hOcnuo4ywsikEvWZK8aeriNKh/D3o42Dhf1uRwv
	uBgvJRquijbRdAlH3SPIr1u5R8bnNFI/A6/gbFGKPz1vKpctlYIxsm9qSD+6PDpM3rnufQreJeX
	ScAu7dJTvaYRzlzQwKoIkOQfuY6MUkViwn8gu3/9HRpc9+xn1iT3UQeUEvUEhyWZKmaz5KDf4ym
	0m8KuTv5OtrxP+OlD+0mRO+oFZpWuCpdxJzduIOJ5QMBvg+Zggc6CbOb5fknHvh5s2+gPvnfdJw
	mM6UJYfJKsTLPoeuwLbH/ZSvCOH5CwLIMpKLQRHWEQ==
X-Received: by 2002:a17:903:983:b0:2ea:de20:51cd with SMTP id d9443c01a7336-2f47b7e1cefmr12174025ad.9.1796956070163;
        Thu, 10 Dec 2026 18:27:50 -0800 (PST)
Received: from localhost.localdomain ([183.62.176.219])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d990c6csm4888795ad.32.2026.12.10.18.27.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:27:48 -0800 (PST)
From: Yong Liu <pkfxxxing@gmail.com>
To: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
	Xin Long <lucien.xin@gmail.com>
Cc: Jakub Kicinski <kuba@kernel.org>,
	linux-sctp@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v4] sctp: fix use-after-free after association migration
Date: Fri, 11 Dec 2026 10:26:37 +0800
Message-ID: <20261211022642.347627-1-pkfxxxing@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261120035521.2098757-1-pkfxxxing@gmail.com>
References: <20261120035521.2098757-1-pkfxxxing@gmail.com>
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

Hi,

A gentle ping on this fix. Xin has acked v4. Is there anything else I
should address before it can be applied to net?

Thanks,
Yong Liu
