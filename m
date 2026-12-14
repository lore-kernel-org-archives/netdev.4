Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.214
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797218016;
	b=A++d9dR7kR11qbftqeLIjPLnOz2Bmj387isRIfBlB005qBpPhHTFgaakgiTrrHrmA8fN
	 W81UcNs21tS09/apKMSvAnacbu9XMuwdIscmtvA9jX+BMMljV4lGWELnJEREqdAzw1jZB
	 kTuZLCtfgVFVMVQAbmRWQN9PrcnmgfiIdLUyDEDCUpQm0T24uIm6QncPQXduEIxYy+E/r
	 b4JLTfFfHuErJwZYF46aZI3QCeWbG5QvTdrX1QCkl1iycQV78iMDXPXh8VFa8ePjoxxbQ
	 OrYuY7ybIzZMyw+DCIDdsRNt9HB60pOLsDpu8BTnsKGAF73+SdS2+JMUUpnMc5ld4XQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797218016;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=OyH64EzQkeAlejlXOdGmzX48mUsrAujI2ApsPXXrv7M=;
	b=VQLCS3S0MpNfV69b92dlS9HEoSqRjqVOW/U1mwiU49kBe2Wn72ZrnzR+GTQd5A7x1Lqb
	 lyl281OXncnir2RJxx5Qkls01gfiKPicgHUzkuiPTMG453M+5ENIY8HBhJksk0+MtpRN6
	 zvY8NnFqqRV0dnLESNgYWYQNwlCFyDAOwmJa7rokhEN4Jor5T+HUs7MtQIdDwA1KaW9xO
	 CFS4JFTzRNbv8nY3IETAjI/ptgWKSaVR/4gz1qOIv+013opVgzPikBZEodBvl65NYECjg
	 1RQyPZ+LRwCfLLIfpHq+Gv2gITeIQEeqy9dUhTewro/F4wDhcel6P6nN/lDtqV6l+Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="cIKjbS/6";
	arc=none smtp.remote-ip=91.218.175.214
Received: from mta0.migadu.com (out-214.mta0.migadu.com [91.218.175.214])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A717606A31D
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 03:13:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A717606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=cIKjbS/6
X-Envelope-To: netdev@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=jbnA/NOYIkikY5r6d/MdxtKxekcOJ036TEEbyIdj6aU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797218014; v=1; x=1797822814;
 b=cIKjbS/6MEIBEZqIKPNiG2grPdxbeCrbtUis/VPRv6WprSSN4J3Mv8mMr0erWym99gUKjoU2
 J7fdObJ+5ieLPQz2diGOZkAYN1wp+sNEHz99YwZgAkgQC5VRIJsdl90eboOKAfuQlhsp5M3R/WT
 1Q3FDRsiGicO4MF7gmNL3LdE=
X-Envelope-To: netdev@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id fccf3872dcee297a;
	Mon, 14 Dec 2026 03:13:33 +0000
X-Mizu-Trace-ID: fccf3872dcee297a
X-Migadu-Flow: FLOW_OUT
Date: Mon, 14 Dec 2026 11:13:25 +0800
From: Hangbin Liu <hangbin.liu@linux.dev>
To: Dave Seddon <dave.seddon.ca@gmail.com>
Cc: netdev@vger.kernel.org, David Ahern <dsahern@kernel.org>,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: Re: [PATCH iproute2-next 03/15] ip: link: return the afstats error
Message-ID: <ax9e1VfaQ5KSJH6i@fedora>
References: <20261213230529.2107201-1-dave.seddon.ca@gmail.com>
 <20261213230529.2107201-4-dave.seddon.ca@gmail.com>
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
In-Reply-To: <20261213230529.2107201-4-dave.seddon.ca@gmail.com>

On Sun, Dec 13, 2026 at 03:05:17PM -0800, Dave Seddon wrote:
> "ip link afstats" exits 0 when the device does not exist, and when the
> dump fails, because do_iplink() ignores what iplink_afstats() returns.
> 
>   # ip link afstats dev nosuch; echo $?
>   Device "nosuch" does not exist.
>   0
> 
> Return it, as the other ip link commands do, and return -1 from the
> two dump error paths, as "ip link xstats" does. A missing device or a
> failed dump now exits 1, the same as "ip link show dev nosuch".
> 

Maybe

Fixes: 837552b445f5 ("iplink: add support for afstats subcommand")

> Signed-off-by: Dave Seddon <dave.seddon.ca@gmail.com>
> ---
> The two dump error paths were not reached in testing. No other command
> in do_iplink() drops a return value.
> 
>  ip/iplink.c | 10 ++++------
>  1 file changed, 4 insertions(+), 6 deletions(-)
> 
> diff --git a/ip/iplink.c b/ip/iplink.c
> index 6b325e20..5af0be0f 100644
> --- a/ip/iplink.c
> +++ b/ip/iplink.c
> @@ -1704,13 +1704,13 @@ static int iplink_afstats(int argc, char **argv)
>  				      NULL, NULL) < 0) {
>  		perror("Cannot send dump request");
>  		delete_json_obj();
> -		return 1;
> +		return -1;
>  	}
>  
>  	if (rtnl_dump_filter(&rth, print_af_stats, &ctx) < 0) {
>  		fprintf(stderr, "Dump terminated\n");
>  		delete_json_obj();
> -		return 1;
> +		return -1;
>  	}
>  
>  	delete_json_obj();
> @@ -1835,10 +1835,8 @@ int do_iplink(int argc, char **argv)
>  	if (matches(*argv, "xstats") == 0)
>  		return iplink_ifla_xstats(argc-1, argv+1);
>  
> -	if (matches(*argv, "afstats") == 0) {
> -		iplink_afstats(argc-1, argv+1);
> -		return 0;
> -	}
> +	if (matches(*argv, "afstats") == 0)
> +		return iplink_afstats(argc-1, argv+1);
>  
>  	if (matches(*argv, "property") == 0)
>  		return iplink_prop(argc-1, argv+1);
> -- 
> 2.56.0
> 
