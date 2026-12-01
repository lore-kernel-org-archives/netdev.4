Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796146639;
	b=joTbibscmw88dTMT8klmKYFOiv1NT+1mKb3UGQWHdKkHmLDDyET9CYYEOwbwWXCNX2Ef
	 9xGw4X4mDZpvXTW/abOtEw4XbPoiYkHnEAAXyY3t6kQrMD3uMZuUdWKyjyXfiJzxeLKta
	 mFyyFC0rXhDod1E7dc7Vbhu9fw5XJFY2EvF8j4AgjdAvQWYI5nTeBT2DTSd1zuavw2ZcQ
	 pyY+20vYydOapQKaa2u5yvbwkfdPIEop0F/seLbKj4X7MjsJ8wtLdmqVDxu8uQn/JqhIY
	 brfEXe7tMZjegEafuC52WumDKmAEzryOq6mKdMYYSAhzusscXiL9lFfwtGxb44AR39Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796146639;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=tpTRsJBFDO2Rl7cGfe341kX+GmAcqNkx6mBALshHvW8=;
	b=TlFJoKCRqiclaTIGO5TQDk17QemlE643dC9kQ1dNeVmxQAgF620ou2fuXYyTMSW23x4t
	 WOhF8bu6+5mumBW2iTXY6hC66P1007Mt9+L6LUIuHgPxZepOAiM4DtGjH0+/cQGrzccHE
	 9sEiniM4c9oDDxBuieHcR6854JY1IoenclsXL3348vDWm8x7pIjOeZiiyhLF6OqYNnmlH
	 c7HUp7/2h4JNSE6calDjXI6ITteGP1cWXJAfvIj5oJkrPonIy/4yNrJMeRSwuYsQAwL+4
	 IgnjPc8DsVmV/eJjhI1DtbzoNoLpQBF89f0HJwW4mnWbJ7RHVIoVLt5lqpy5UtlAORw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZgqTa00f;
	arc=none smtp.remote-ip=74.125.82.69
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5F88606A322
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 17:37:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5F88606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZgqTa00f
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b5bbedcdafso3471040c88.1
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 09:37:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796146638; x=1796751438; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tpTRsJBFDO2Rl7cGfe341kX+GmAcqNkx6mBALshHvW8=;
        b=ZgqTa00ftSteLPRegVsiR7VWfoWzYyOB5bb1crgDLwTASZXSz0xnMv0UOZ+LNU3XMU
         bFpTEjuAS1aoS4geWyHlFiBYsbJjuIlrfo/mSHC49sd/Tst0M3kGZfYMULSwP1NdwDVl
         GZWzx17MXrOkSOpIInTUcs17kt2DfslnQ5Pl+1CmJ0EOg2FCW5ltmGU3PDB2nsJA26UJ
         rkTriFTvxV6mXvOtqFaTNjmAI6JM+WnmSO9rnIDvEW3XDbqPJMO7eeW3BkrVvWeFNH0q
         lBYLL0kqHmrXHdS5IL3fTCMnp4UOkuDFnuDVCt6Uu0Z5fU2hU7TBDwjSrD8J407YyEZI
         c++A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796146638; x=1796751438;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tpTRsJBFDO2Rl7cGfe341kX+GmAcqNkx6mBALshHvW8=;
        b=oEfSOF3G9l+eo0lQ21hDlKyUQNioP9pXA36/tj1UDspFYtJ7xqH/7MgdyQCsekWGc/
         QyVLgc8qURAL0abYSQvYoNHnLhYAD3O0IkicAwRIi6aeVIWlwdSkkQv2Gn4IPPw8WmPA
         s9LaNQdoXwynTgk15jUPYk/xOScCm4u1RFijztbwT6KmF7WEa9jvj/iZvcJTbg+Xdmtx
         6NSPDJs5HTipCbVZV8bAG19YVeNUKalV1v01FWOQJqUyXWx3aVFEbIT34rzrQhs3D7yt
         vfIVRl75LNV8/cM8zWZ7QaE+58l9TXng5ESY7VY9YDM4e40Z0MR2NnPyWlvWeA0Cqjir
         REWA==
X-Forwarded-Encrypted: i=1; AL+hErHJfgoxkEsWXSkftFj2MsnEZd837n7kAbt4Qg4VCLkTcSDrqQPCEvougTlQQYoFbE4Zfk6swxc=@vger.kernel.org
X-Gm-Message-State: APuU4Z811Ou63nvhgzs7ZJ2BxmitJXXsnidAOP5AszwrSsVq4SK4pV7Z
	ehG9DKrwWfa2lTidHGR4R09i2IVmWdlFjaVSolo+OYSj7cLri98EvGzwKi3h6+qUMWCQtUmcu5w
	COtd+fmyeiA==
X-Received: from dldyr19-n1.prod.google.com ([2002:a05:701b:4513:10b0:1b2:375c:827])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:7f12:b0:1b5:b713:5e09
 with SMTP id a92af1059eb24-1b5b7135fccmr5028194c88.26.1796146637733; Tue, 01
 Dec 2026 09:37:17 -0800 (PST)
Date: Tue,  1 Dec 2026 09:37:16 -0800
In-Reply-To: <179591373694.3135.13755573347057829013@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261125004231.1007868-1-irogers@google.com> <179591373694.3135.13755573347057829013@kernel.org>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261201173716.1421652-1-irogers@google.com>
Subject: Re: [PATCH net-next v3] tg3: Avoid writing uninitialized MII_CTRL1000
 in tg3_phy_reset_5703_4_5()
From: Ian Rogers <irogers@google.com>
To: netdev-bot+sashiko@kernel.org
Cc: pavan.chebbi@broadcom.com, michael.chan@broadcom.com, 
	andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, llvm@lists.linux.dev, elkin@google.com, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

On Sun, Nov 29, 2026 at 12:55 AM <netdev-bot+sashiko@kernel.org> wrote:
>
> [Severity: Medium]
> Can this still write 0 to MII_CTRL1000 when phy9_orig_set is true?
>
> Once phy9_orig_set is set it stays set. But every pass of the retry loop
> reads MII_CTRL1000 straight into phy9_orig. __tg3_readphy() clears the
> output before the MDIO transaction and only fills it in on success:

Good catch -- __tg3_readphy() clears *val before the MDIO read, so a
later timeout would overwrite phy9_orig with 0.

Since this is 20-year-old BCM5703/5704/5705 PHY reset code that I don't
have hardware to test, and it has already taken three revisions without
a clean fix, I'm going to drop this patch rather than add further churn.

Thanks,
Ian

pw-bot: cr
