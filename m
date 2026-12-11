Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797024812;
	b=AX7Q+jcnXfHfa6Z5Q1i1xDphWJ5s2q9Ec7uqC9X2e/G7s9o3AnhXhGyu5cW3aMQiBCPr
	 muzYrDFBurp83p5QLwlyr4zNBtvq+vjaLIJrl6TbRlsiERVlidg+PpNodaAI/aJbR7Quj
	 4z/V1Ue9PwbeJnykllhtP4s8VvYxLCQ/fZ04DVvqh6eWqPIL1BXne2xR43sZo048ESTqm
	 588EpFlssRExCHCaecyd03yUXIkNv73xlUzHZh9VtwXNu08IciupthSZNUOGja0uOX5k1
	 D2rtYZ4OOG2HCW31Lz1h4v4y0LOrwjZ3D/VBDRp/N5zIhEtsoZ57/7lYfIuAVJkPyVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797024812;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=c/W2EufhlgUfqMCJG+n2bio3RLzsr+WzL+HvxwwCZBg=;
	b=HkzHl+4zxUKCLPH/Rzr424rPxPHkzFPSb5SbWhodAMSEjNffuIiwL3lZ4WI63aJHwVdn
	 Qo0V9NpA96lFy2xcarJ5Rl5bP6MqV2cMLv4hYE81QVmUUDtIy5iUFTlU1Rt9W/ORjh584
	 3Ep4wIhCUFfPEOkXTWzKQCuNNCh021HCexpNuiQ66187P2sS4L5FAS5YRgD2Km7oFCjH4
	 OUppbxd/UXAA4SARas36TygiolL5AMyVdqRA4QZjYDy0c2jpzHpewcPeHN9AZhYjcps9d
	 hy04HiJ9EbsM7q+kb5UhBr8gYTmz3tjEla7vhuzNDHV8LH1zAD/zy5HPE9mGVE59vUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=huDEHbY5;
	arc=none smtp.remote-ip=209.85.222.199
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2293C606A32E
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 21:33:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2293C606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=huDEHbY5
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94a37bdbae0so207430385a.0
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 13:33:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797024811; x=1797629611; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c/W2EufhlgUfqMCJG+n2bio3RLzsr+WzL+HvxwwCZBg=;
        b=huDEHbY5fJI0dhHFIxKjFRm4kmnEZ1SsxGqeNPx51bkEpYJNhmtNhfLFGzbRk/f5OO
         LO3Ah2UDYqryu0DLBwm0dvcJh1uhLz0AMoTazpf+mCua3YxLCVBUsq3o7A2okFk/pbsC
         UQXFUrOqqPQPzdO2rxJP4I3dFhPpeB2WdVNviA00sei9KkM4qwsZi2/y/vd3sTg0Viis
         knJ2EM/yCcp6nERuq7cfsqIhmcYPCKlSR3lpKVw9F4RYlZotAdk1nzMDsyqF3BijqZTj
         cABNvQOEgW+FQ/3vXqp7XV8ORT1vCqgWxabwFBTys+Xclip9bNDJKDLQ3iGlGq+L03em
         bMuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797024811; x=1797629611;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c/W2EufhlgUfqMCJG+n2bio3RLzsr+WzL+HvxwwCZBg=;
        b=UHZcnk5Iak3tJ2tbxxRQJ5zScGXd208Efooc2kyoW+PaEFLs9RPD4AD14Mdmpd5ZKA
         yU030+EPUYziKF5dABQ9nYk9dxzUrRQjnNDz2w7gEKN0kJN64eMRFKlOnJVl5yYp0uHr
         S/zqydHToFYZjf8J47NZcSTYjn1EEstRvNv4jFKobOHfblQGEJuigc/lNYJd5I9bs/lU
         VtxKA11+gzeoTclA8nrgJr2X/8QzcAGvg42J24kJIdwoCAZcR6fgdwFQJTwzEnPeNUjP
         w75EXsdhe9IR/Db+pYVkYbP0gTBrkRiqrdReoC9qoLDAuzzl4Ghv2i1oPg2Ii1VpGD+d
         HHJg==
X-Forwarded-Encrypted: i=1; AL+hErEDa8VchXQgf727HRCdSuk0HB3Cz0ikBvv/OjgZjFoE5vr+C+EkZzwMcoLXMwZj+0VTBd+ukp4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/fTwLDV2eQUqTR9I/yfI1Ng8ryaSzalK0fjN7IrNmcdEniro3W
	aiMyHIEUjfmV3m5qplT1I49ezCUGcqrZHyNycGVV/5+CvnaPiVPdGmfQPuKuV5I5a75I43ufObd
	oLpJzIRKCSQ==
X-Received: from qvbob3.prod.google.com ([2002:a05:6214:2f83:b0:921:4456:6f33])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:370f:b0:949:b8b0:1b11
 with SMTP id af79cd13be357-94ae6d75df8mr669679085a.44.1797024810624; Fri, 11
 Dec 2026 13:33:30 -0800 (PST)
Date: Fri, 11 Dec 2026 16:33:29 -0500
In-Reply-To: <20261204130610.2419077-1-liguangshuo@mail.sdu.edu.cn>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261204130610.2419077-1-liguangshuo@mail.sdu.edu.cn>
Message-ID: <willemb.230e033ee01c6@google.com>
Subject: Re: [PATCH net] sfc: falcon: Fix potential stale NAPI thread
 references on channel copy
From: Willem de Bruijn <willemb@google.com>
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>, alex.austin@amd.com, andy.moreton@amd.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, alexanderduyck@fb.com, weiwan@google.com, 
	hannes@stressinduktion.org, netdev@vger.kernel.org, linux-net-drivers@amd.com, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

Guangshuo Li wrote:
> Channel cloning copies the NAPI thread pointer without acquiring a
> reference. If threaded NAPI is disabled by an earlier thread creation
> failure, a later cloned channel can retain that old pointer. Removing
> the old channels then leaves it pointing to a stopped thread.
> 
> Clear the thread pointer before initializing the copied NAPI context.
> 
> This issue was found by our static analysis tool under development.
> 
> Fixes: 29863d41bb6e ("net: implement threaded-able napi poll loop support")
> Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
> ---
>  drivers/net/ethernet/sfc/falcon/efx.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/net/ethernet/sfc/falcon/efx.c b/drivers/net/ethernet/sfc/falcon/efx.c
> index 0c197b448645..d4431b706475 100644
> --- a/drivers/net/ethernet/sfc/falcon/efx.c
> +++ b/drivers/net/ethernet/sfc/falcon/efx.c
> @@ -466,6 +466,7 @@ ef4_copy_channel(const struct ef4_channel *old_channel)
>  	INIT_HLIST_NODE(&channel->napi_str.napi_hash_node);
>  	channel->napi_str.napi_id = 0;
>  	channel->napi_str.state = 0;
> +	channel->napi_str.thread = NULL;
>  	memset(&channel->eventq, 0, sizeof(channel->eventq));
>  
>  	for (j = 0; j < EF4_TXQ_TYPES; j++) {
> 
> base-commit: 24a19b953e2a3d0ea5a8c4951a0ab8f32720c907

Please address Sashiko's High finding: the same stale napi_str.thread
copy bug exists in efx_copy_channel() in sfc/efx_channels.c and
sfc/siena/efx_channels.c (sharing the same Fixes commit), and the commit
message understates the netlink napi-set + ethtool -G UAF trigger. In v2,
please cover all three helpers, note the lack of hardware testing in the
commit message, and target [PATCH net-next] (currently open).

pw-bot: cr
