Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.189
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797218466;
	b=5JYvftdqCSDVJmJHZjnlDK2ALmtFrHj56R2/BC5ueuZ4/TIhgZ/EQiU1Ux1EPuNRQ/Vg
	 7HNfIPDQZ2RjnJI9Z/7hHIxwaDmBo/ZJb9VUPrHSxJIO7R2nAJekWWwyx5s3KOD2xTnFs
	 aTBp9oj/BNI/You4aYZ/NUslA1kC5jyC0MlpYWVeNGB8wXLCS6DLjyukSDwZliViAtfnN
	 Mc6FTfaxzPEdJzwz4uYveAhBzSUzrLe7ZWMemUOH7yFSei1gFcBNhbjDCJB3EY8ZN/NOt
	 LG6vXnhwKtzb+C3JpbNZshfSz5De1r296cx4xoRiuVU2BMCUVp1B+o3/79LbQG7tlPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797218466;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=CbpjrEk69Ody96nKxcxPvjDKuiEC2DiY2QTZfELU4q4=;
	b=NFe5mGONN4ZajofNGTUbGnDXv5faxwmH2U83e1LpHH20JIhYhKgCZgBLBof/v4S73Wa0
	 ALCcSjCoMZ+3HqmKGFvZ55C//n2AFIUeECpcSmQOjveQzq4mKDpyLJd8MNkThNSbFoBq6
	 x958whWyJG1X0c2t7gv/LbdwRPM0CQ4ZGGsO3+xpcPZUW1578yrOBVbSQamnJrAwfs2ZW
	 EwXObix6uwhsTugDRcXlUaFKxRPeDqoU8EYIS9iVBAd8mSUez+ZnWlHkb0h3agjDV2ii6
	 X1gLGqIAzZq0hSxzm20m+PpxExsFTMD+wjmuPtZkeU9p2ZWZmc2o30dldO+CCkGs2Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Gy0Q97vd;
	arc=none smtp.remote-ip=95.215.58.189
Received: from mta1.migadu.com (out-189.mta1.migadu.com [95.215.58.189])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91E46606A31D
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 03:21:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91E46606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Gy0Q97vd
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=9ilpI+1/PaaSN8EsjwCAFmlKSKCe+vS5aPO08PyvZiA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797218462; v=1; x=1797823262;
 b=Gy0Q97vdmS3BB3ync3GljdnmW6n413Mpd/vC+Ct4g1bTMl99AzMKXb1w+ujuahzUvxR3+umG
 j5recPWjBjucBS+uzjZFdfYzZlo2Ioe8PyJcj+LKodN0K73j7rlOahmsV4LxJFM7L8v/56RTAwh
 P6rhpfJ7kAcr3yvBr70HX3i8=
X-Envelope-To: netdev@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id 63d80672103f3d9b;
	Mon, 14 Dec 2026 03:21:02 +0000
X-Mizu-Trace-ID: 63d80672103f3d9b
X-Migadu-Flow: FLOW_OUT
Date: Mon, 14 Dec 2026 11:20:56 +0800
From: Hangbin Liu <hangbin.liu@linux.dev>
To: Dave Seddon <dave.seddon.ca@gmail.com>
Cc: netdev@vger.kernel.org, David Ahern <dsahern@kernel.org>,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: Re: [PATCH iproute2-next 02/15] ip: vti: keep the tunnel's device on
 change
Message-ID: <ax9gmPidlK5LSDKZ@fedora>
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

Maybe add

Fixes: 735793390700 ("iproute2: VTI support for ip link command.")
Fixes: 2f7fbec2eb0e ("iproute2: VTI6 support for ip -6 link command.")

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
