Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957018;
	b=0HyaQsdSSJvtg/VIp+Ybjz49KDJijCLDUsJ678r+J4G3eEOi1NU8aDmdPP8JLs2VTgTH
	 Xpqp/U1Q+HUyPtBPfBxJ5f+hC4dWqZpELMletv7RsYX1SkVe7QXwAbkA5+hDrqKD4Robi
	 gMgFy8rDd1XtE8L8+r1hW7abSWfPmL3ettGPhJ97kp4tYScoUr/Yv9arg1U4yrNuKI16O
	 vxAzuG31fXAKaa3VY/XYkgaoFRIItf8SREa7RAx9PxAmmxaDGPdHfpmoMytTIjcaO+ah6
	 6NQAxM3/yVLriuThTmJVxae37bysGvDn56qmPnhsjBxGPsMD0TKZEW/x47fH0jCTsVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957018;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=nuil/mo4hdkJ2+Su443T6RfirZEe7MyTX0w3je/pdGA=;
	b=ZIvABgdZlcWXrceFMpGfyI6q7KAz+wg7Cwbaop1DZ7tKkTBcRpcews4U4pUJiHICwRiA
	 QzHo6f3KIwZwRf5jBUe2oy6F8rO1/4+oK/YMklVLgEm/cBjIqgwewm2HVF8ELRxtOuad5
	 mmUZktoK1m48o0+LfmQDUfXxUTCAtdBNTcZeovxjsKROpKsF0Y/vZbe12SdqhczRI2yBs
	 qeApqqh3p03eVL9yoN2sKEHQ3Gz9++tHWFmBzY0VWzmYJrfeheUyT6KlSn5X3ebpC4NCx
	 tzsOyt2oPH+SsOqv/kiPJB++F/XMhGJFBdcCJiIfEWQrEfglR9XxVksBP+OL1cFoJlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EKklWtjF;
	arc=none smtp.remote-ip=74.125.229.5
Received: from mail-dy2-f5.google.com (mail-dy2-f5.google.com [74.125.229.5])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48EAC606A325
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 02:43:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48EAC606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EKklWtjF
Received: by mail-dy2-f5.google.com with SMTP id 5a478bee46e88-38741546de9so130782eec.0
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 18:43:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796957017; x=1797561817; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nuil/mo4hdkJ2+Su443T6RfirZEe7MyTX0w3je/pdGA=;
        b=EKklWtjFflYfZq3uWCbTuay5eav9dLB/PxzhS7S0FBovCqy3BvXdJvFFGcM/4jvL6a
         BgsczsQgImlpp+d7iJ8GzY+GdlQ7h7GL5UHdxzhvD9oL59rR3xbNOTOgG4nnTtfJrXEl
         c48MXVWW8QTzUvNunZauuN1pZT4TSCOOTeZcHhOAFm3L0kwmCJVW8X+9RlsXrnuFNynL
         eHb1eJKMxAmPhtU6VUeGYMy1htLorFJ3j7YzPTjmwD4Aac01VHd7mlIgdn/Lbi8KakF/
         oSvxvYQfMH0PLq8ih/LU1o9laL0BufhVJjE3uYPKEuZBwvkVQlnZNpNv3BqozthvOcIR
         va1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796957017; x=1797561817;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nuil/mo4hdkJ2+Su443T6RfirZEe7MyTX0w3je/pdGA=;
        b=RS6ZyO0x2DmtFUojg+KiY7EnfxpNMxNcmw/X9mAncEMC22D2kZFdKtV772X4RTn1q+
         tNF/YY9YXMOkLipHAxwGCcdoqWkuUTnZjal9ZtuAVl/kDRYtXA/1MddDE+L+Fz2f04R5
         NELwiO8YD+J74KR3ZYJP2Zxa2L1PMIPC5sdbRmxaHBZvZmjIbFPH87bHh7EB247o/bmo
         I99FgXhgNzcuvdOo/EA9/l/USg+qvT9+1FSeAQJC+8f5BXYKZq5i2XJLakgSgVCQr1Ww
         u+Vrk4koJkNxj/1YMEE+kt98VwnaTOX9K7QdebQTyAWdnLX7jfVsiMdYFdl/ZYnrLrlf
         s5QQ==
X-Forwarded-Encrypted: i=1; AL+hErHKf08NG2F3khsQiMwmHlQi3CRWmmFmeHiZPqMyqLiw3Zv8kQjVk3jnsQtx/SIuk/nJrHsUHHA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8nb5hoD/1tam+2w5CaarN+RQTT+hcdL+DWKHSzjbn398iEy+YX
	k1JVy90dF0PobnENU0BD2BKpI41ZMTwdRCOqiuFclcSAnbI91DvR8NFd
X-Gm-Gg: AZFdTZeOq8udvcZaa+7RqK026ByZlhYUMFy9LlEqBbkbriVqxync5JulU03tXoAgoGB
	EY5yiKgi2xiWKNyTM5cjH92HLAzP8cDOkQXuUqvYVnXR99/YEdacE77OF00TifWRSyGpfIvX6iK
	rTAjbvthQ9fEkjpc7a5Dou9l0Um7niFYHxCmcmDIWVdtpyFqhqmlxMWy/dJ0LglCYfwuhmyP+JO
	fXU9ITQpV76XL9xmxxWgZ8SbMXpxtCSzHFoeMX+jEAURTPs3zuq39A1IWJ/ngA0mANg0W4BIcp6
	QgPDp0pVjdRYY/ZdQvGFfemn4AOcEeElFHN5n7SwJSm4EEbqAIPLbgQZ6Eupb+iZmllq1sp2ryK
	vqPEpdiVRTwY1yiGlke4cGJJvyQlX+2/7pMr6jS3ysZVeGiV2f8ofBD/r+5UJyZeU6KGtZX+pmg
	9KWq+uFanDhlCMWArDe2Q2bzspYlbxsAlbc8JDwLykgUTk3DPs1WlR2e3leLmWsd+uhiUfFotpK
	rFgZAjQStiJDgQ+Gsrj82aS8G+3xwaw9O91GKDvxMNjoljFgRvmP3Jy87+s7ckV87zN6CubbMcl
	/GHr4wGEM+yxMK8jYaFCFUcwuz8864z04ow+6J8oP+2NOMI52QYOgT1IhX+wIOXBrBn1KBt/d7b
	flAMGQ51JdazxqGZmQclPfE1sNMkkpquRk9iVc5XgDQpNPr/BYOIGb1AVBqRVAJAuvg0J4kI2fx
	JPx/6O7c0syO0=
X-Received: by 2002:a05:7022:7f01:b0:1b5:f6c7:1069 with SMTP id a92af1059eb24-1b614ea022cmr1397406c88.15.1796957017123;
        Thu, 10 Dec 2026 18:43:37 -0800 (PST)
Received: from [192.168.1.16] (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618c09b34sm686022c88.8.2026.12.10.18.43.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 18:43:36 -0800 (PST)
Message-ID: <9cc9971f-8e06-4192-93ad-8dd4167294ac@gmail.com>
Date: Thu, 10 Dec 2026 18:43:35 -0800
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: Missing from stable Re: [PATCH net-next v3] net: starfire: fix
 ioaddr sign-extension causing ioremap() failure
To: Sasha Levin <sashal@kernel.org>, Simon Horman <horms@kernel.org>,
 Ivy Lopez <skunkolee@gmail.com>
Cc: ionut@badula.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <bbf1a2b9-5fc7-475b-9d70-efb969bd37a1@gmail.com>
 <2026-12-09-1-daily-reply-0013@kernel.org>
Content-Language: en-US
From: Ethan Nelson-Moore <enelsonmoore@gmail.com>
In-Reply-To: <2026-12-09-1-daily-reply-0013@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi, Sasha,

On 12/9/26 13:21, Sasha Levin wrote:
> Queued for 7.3, 6.18, 6.12, 6.6 and 6.1, thanks.

You're welcome!

> What you did here is the way: a mail to stable@ naming the mainline
> commit. We cherry-pick the commit itself, so the authorship stays as is.

Thanks for letting me know.

Ethan

