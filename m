Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797217798;
	b=I2x2L7vLLshgbpJ7reKsIl6p5LLrUkTGV/N18v3Bg+cVsdO7ULnEtwa69a+DdghR8Mtg
	 7+2ntMflxjUS6dONAUV8lfdK47aPsyBoglgFeyTouRYL1+BNZkWbjPI8A/bPE9OEf4NXt
	 vIjK7F7/eWvmsclVcDfQEw1WwzVHQOefJCgcGqip/V0Hhu25YEXQqYaU7EjHq/7mTGwMn
	 d4Jm40jizb9AtAHAO88eIsR33+yKZxvmqu+p25w0oxS2zqyf96+d42+GBEsZMS87QpUSO
	 NA52lVzKy6GC9ERWVHxo2tptfGDXHWLFKX+TJS7g12aaqmlP0bwj6ugmJ0SrYONEhjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797217798;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=JIkE5nVNXejzAaJh8SUkUlOufMCllKIUQE4FMAxtexw=;
	b=X+Kw5PuwJUn0KiGzuAF21riJAJ4R7R0euNtzsRP2yPGX2Q1WkLssdhYyare/limt53HT
	 vdpfdMJ5xFAN+bWyXkwkO7jfjlkqbSimKHGf6H7I+dyOtbUH/XFmKIuFrHxs9EZDr5K8P
	 yNgG84aD0RdLdj/ryh1j3uzDTFvC7tFczUccmb7Gy1b6D574rjN7H9HDGhx8jsk00nSo/
	 CyvBs3No0JlZgNZgiz3hUkRrXvBf5DhuJ2pgiZHSBEl1ViB6wx9r+a5lXbWldRDK02KTO
	 SMgsh7Mi2oJGgvLLx+IHscMu+jmCJQ0TaQAKAUscEwjckLVgszVO+U3iNPlVksJr8zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=YLkF5aiE;
	arc=none smtp.remote-ip=91.218.175.184
Received: from mta0.migadu.com (out-184.mta0.migadu.com [91.218.175.184])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE0B0606A31D
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 03:09:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE0B0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=YLkF5aiE
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=vKjovGkuWJJvZ7u90pK1RTQQ9YZXCTaq3/q9gSwxtcE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797217795; v=1; x=1797822595;
 b=YLkF5aiEK5P7Lbj/tB7lJ/jFIdfQOg+vmhwODungY5ti03FC9M0MtcHtrm3iMD7q0bm/kwnp
 y3nJ3rhLhoxIKIYpQOEaCS1dG7eFUuUGDlCjy55Y8Drn+SCoELGFDxhr6EJIMW6t0WYqUC8i5ku
 j9BCBQi8SSqBEG9Uil9KKXAs=
X-Envelope-To: netdev@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id 7cadde97e408c954;
	Mon, 14 Dec 2026 03:09:55 +0000
X-Mizu-Trace-ID: 7cadde97e408c954
X-Migadu-Flow: FLOW_OUT
Date: Mon, 14 Dec 2026 11:09:45 +0800
From: Hangbin Liu <hangbin.liu@linux.dev>
To: Dave Seddon <dave.seddon.ca@gmail.com>
Cc: netdev@vger.kernel.org, David Ahern <dsahern@kernel.org>,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: Re: [PATCH iproute2-next 02/15] ip: vti: keep the tunnel's device on
 change
Message-ID: <ax9d-XzmtJYTIMFr@fedora>
References: <20261213230529.2107201-1-dave.seddon.ca@gmail.com>
 <20261213230529.2107201-3-dave.seddon.ca@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261213230529.2107201-3-dave.seddon.ca@gmail.com>

On Sun, Dec 13, 2026 at 03:05:16PM -0800, Dave Seddon wrote:
> "ip link change ... type vti" reads the tunnel's current options first,
> and reads the bound device's ifindex with rta_getattr_u8(). An ifindex
> above 255 is truncated and sent back, so a change of any other option
> moves the tunnel to another device, or to none:
> 
>   # ip link add d0 index 257 type dummy
>   # ip link add v0 type vti local 192.0.2.1 remote 192.0.2.2 key 5 dev d0
>   # ip link change v0 type vti ikey 6
>   # ip -d link show v0
> 
> The tunnel is now bound to lo (ifindex 1). vti6 does the same.
> 
> IFLA_VTI_LINK is a u32. Read it as one.
> 
> Signed-off-by: Dave Seddon <dave.seddon.ca@gmail.com>
> ---
> Before, with the device at ifindex 256 or 65536 the tunnel is left with
> no device, at 257 it moves to lo, and at 2147483647 it is shown as
> "dev if255". Now it stays where it was. An ifindex up to 255, a tunnel
> with no device and "change ... dev OTHER" work as before.
> 
>  ip/link_vti.c  | 2 +-
>  ip/link_vti6.c | 2 +-
>  2 files changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/ip/link_vti.c b/ip/link_vti.c
> index 2106a9d2..c596e664 100644
> --- a/ip/link_vti.c
> +++ b/ip/link_vti.c
> @@ -101,7 +101,7 @@ static int vti_parse_opt(struct link_util *lu, int argc, char **argv,
>  			okey = rta_getattr_u32(vtiinfo[IFLA_VTI_OKEY]);
>  
>  		if (vtiinfo[IFLA_VTI_LINK])
> -			link = rta_getattr_u8(vtiinfo[IFLA_VTI_LINK]);
> +			link = rta_getattr_u32(vtiinfo[IFLA_VTI_LINK]);
>  
>  		if (vtiinfo[IFLA_VTI_FWMARK])
>  			fwmark = rta_getattr_u32(vtiinfo[IFLA_VTI_FWMARK]);
> diff --git a/ip/link_vti6.c b/ip/link_vti6.c
> index 7362f336..f2124737 100644
> --- a/ip/link_vti6.c
> +++ b/ip/link_vti6.c
> @@ -103,7 +103,7 @@ static int vti6_parse_opt(struct link_util *lu, int argc, char **argv,
>  			okey = rta_getattr_u32(vtiinfo[IFLA_VTI_OKEY]);
>  
>  		if (vtiinfo[IFLA_VTI_LINK])
> -			link = rta_getattr_u8(vtiinfo[IFLA_VTI_LINK]);
> +			link = rta_getattr_u32(vtiinfo[IFLA_VTI_LINK]);
>  
>  		if (vtiinfo[IFLA_VTI_FWMARK])
>  			fwmark = rta_getattr_u32(vtiinfo[IFLA_VTI_FWMARK]);
> -- 
> 2.56.0
> 

Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
