Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796861736;
	b=HWYKqXV33L7MBTf4Q4Dk0VeCRHmF3B/HLVvv0wxeLOx8vTe9/ourbpzO6Diw35/LdAK6
	 IRs7r4HjaOd+7755ld5IYbVHdW4rv+3HEGZ9KzfzWW+20kNcWVoaPrLM1KsjyYJHLArPz
	 H8jP/OGm+MxYVmTc4ebvVjoMGJM1NJdnTLG3IzAV8wni+7ZjDqmr9As9bagBkrqG1KZPO
	 0ymkykGN39VxnuhPFjp/DNHBFaUleKNOWJkA6KaH3MMWZ6IRm4OLlRXn8ABL7LiMBGIna
	 zkT89lJ2ziffCNQoKbTizNszTuOT0leIk1lm8ezWcKRPxwnlVT8YOkzgHQcOYPTl68A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796861736;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=FE0qujN7rFY0YwJ0/w8+Ei3BQMM89ZpSzUgGuv5dRjw=;
	b=DqXraLWDdDeK9AyUx2YSLpbi6cvEvgGtNwe9rPIMgQ9L6dbnMisouH2OhmXT/2U41qu2
	 umFYSx3fPaI5TgQfwVamWQoaYvSGsa27UuryO6CJ75LYZt7MIjBkCc3I5mlu5QcBTDFYa
	 RnLAormm+LWmQFrztsZ/QwefLd9w43XIt34RhvRQD348rJj3Ou/tWG5OuwvMOrQGIbtBL
	 2e9q+HgMkbpqgHiIy0prR63oCgQta16pLeDekkPk0xGOHyPdLuSb+/U3x2RAaS/aFpksf
	 njlfwNxJXSJYgMMWAdlF98gQoRiVHYOUvc8841kutlViqhilTq1DFj5se5yZPX4vV/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=YSvH2CFs;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B332606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 00:15:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B332606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=YSvH2CFs
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-ce13249fff8so170101a12.0
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 16:15:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796861734; x=1797466534; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FE0qujN7rFY0YwJ0/w8+Ei3BQMM89ZpSzUgGuv5dRjw=;
        b=YSvH2CFs75iCoPXcVU76GwFCTDMY7PnInbjqvKsvWjMyTOKuFmx2SV8sZR+lbo38Rx
         KcbTo02bqUFf2lVuolf7F9Y5oHcZz0bPJTPMaJ2QPw5yoZh5rfYpMuuc2O7KEjYFU9Ww
         so0pfKAgTZhrwsxeDeVD0/YQKcrgNPDWwQ863t8jwqWuLY9xsMcV/ypuOKe2W61q3VIp
         84+nwpYQ1mrEzOeNlxPVIm1Uj81hvW8w5ODjFtYT4DjBe6brGxpj3ghkdo5tPAcLlJQU
         vHaH2p+uKD4sPV3XvQZDvpxN89ceW1bjnGE8wIYY8d5R8+Eye0K20efHoBT8gYsv8aoS
         VRZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796861734; x=1797466534;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FE0qujN7rFY0YwJ0/w8+Ei3BQMM89ZpSzUgGuv5dRjw=;
        b=bB8QpwHnvO+rpFPeC8U9KmY9yUnb8YQRNZsAXukezrYXtPs+sFhKIGQKBvi4dj86bQ
         ZvSp/EZ1yTpnMkmiby7Ln85hbAPNoQIuTrRhstu+rHNAKjAwECBjqOZeYkDMLpvSyylN
         uLjj/ySXeY1gvljGvpXzD+27kuNaWc19ucNtEygvEiwLG6WlDGjlxf61BPsPt3Auad4n
         H5NgJZ8RGtI5kPGvraTIcoPVuvgPGoHuh1nLW4yaOw6WZxfE1agP1bodWzjo8gvz6ChI
         SnKJiIQARFQqZRd5vg6fCte8tciHjI+JBB5AB8XyoQTACjfOqS123b8t2gZ6O56WKUoj
         uq/Q==
X-Gm-Message-State: APuU4Z9USYJvIl16AQkuArjPjs3jf0fdcrIQa4KmuMY9p/4MoguESK9t
	whMEQkCh4ofA8GkqTE/EqoCuArzOT37m2s0zIubz0fcWlQGDhCJUO418pkRaUjdHeio=
X-Gm-Gg: AZFdTZfRF43VLfWunhw0UfON0APk6EJtdkIgII8re6nlFMo+5IOZ08RFaO76O63enhE
	zpMgcm3rm29wfs2wWtlzPZXQSRVK8iqWeKKa2MAHhDa641h5b53LW0vgjT1Fd9FANbAg29n/46U
	9AphcE/wVQighuSjupkc8dumPwIteuepLRq3/X5ZUN5XlnUHW2yP6TvJ0iSW8HsLVkqTmdPyL1E
	woasHAl/HBSzPRo9GaJVxo3UChV57yLH6NloM/eRLWJcxcDZVFrxWYrURWFPIDmHDOsMHKhUZlT
	r4ljO9yjWkGzqiGRMWBL7xMTmpCeOoFJ4CAGGpGGN5Z5GLm1lqSGPtaMx1Lo2L77oIvPNlUDX/6
	4xyDB7AduL6PBXEBBtXxrA2uDI+tNf9B/pN3nmjbHhvwiUVkgd3K0uqRq5a8qpYPOMAEza5cJmR
	9JMA/5fet5AlqnAY1k5C3Lp+979o7vlpbQJ5CgVLpeMVAdVkTDxhNxKnJBxW6V4lKkyIq+jHzkA
	XoP0jJW9fmK4fNVGxd3nI1oVxUXPR9CSSTYTJ4UjMeCFNIYiQgIfjzZijQD4BIpBoky/HwdAF93
	wplO+RqLPWXx/3oTGBGAWki3xNUlZnmD5HNQslas2PkYe9A+h+1wNqIXjfHeIbX4z1YK3Ok=
X-Received: by 2002:a05:6a20:7f9f:b0:3eb:3c15:48f with SMTP id adf61e73a8af0-41db18d6e19mr826139637.32.1796861734555;
        Wed, 09 Dec 2026 16:15:34 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1746ed31fsm2203584a12.10.2026.12.09.16.15.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:15:34 -0800 (PST)
Date: Wed, 9 Dec 2026 16:15:31 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: patchwork-bot+netdevbpf@kernel.org
Cc: netdev@vger.kernel.org, dsahern@kernel.org
Subject: Re: [PATCH iproute2] tc/em_ipt: fix error message to stdout
Message-ID: <20261209161531.367dad32@phoenix.local>
In-Reply-To: <179684580416.2594554.6547154577252954328.git-patchwork-notify@kernel.org>
References: <20261206215944.3469261-1-stephen@networkplumber.org>
	<179684580416.2594554.6547154577252954328.git-patchwork-notify@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Wed, 09 Dec 2026 19:50:04 +0000
patchwork-bot+netdevbpf@kernel.org wrote:

> Hello:
> 
> This patch was applied to iproute2/iproute2.git (main)
> by Stephen Hemminger <stephen@networkplumber.org>:
> 
> On Sun,  6 Dec 2026 13:59:43 -0800 you wrote:
> > Message should be printed to stderr to avoid breaking
> > any program reading json from stdout.
> > 
> > Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
> > ---
> >  tc/em_ipt.c | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)  
> 
> Here is the summary with links:
>   - [iproute2] tc/em_ipt: fix error message to stdout
>     https://git.kernel.org/pub/scm/network/iproute2/iproute2.git/commit/?id=4674eb8e9b78
> 
> You are awesome, thank you!

I reverted this patch. Since em_ipt.c is going away in iproute2-next
no point in fixing dead code
