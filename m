Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005959;
	b=RUvM+ADGIOftVvVgT6/Bilfxa9Zns3Ai2CUX2iNPm6f1Ic444c26Xavk1/zZnj7jcSsG
	 hAEwcye4fyHcg94eUSKSxxTkAr60S7I/ugn9GCc4p24OHwP18GSW5rYEiYPx4wTzrlrLJ
	 mkQk0lyvCwqrCzFAFpiMDXcJgyVLZgUk4NTxqHCFe7GHOXsxvkmjPl/rMqq/hzYMWIIWX
	 LZ+BcJmekkwXMbjy/KyL81NgCL5P8lKgppFMq/ilGN6Fj4GqVid2znTy7wUlWLraGX/3G
	 9lCBlDJDHqQDsm5/ZN6CduRGp1Jym0rp+lVRu+At0C+gUbxyt+ZsSnjAClogS10s6zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005959;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=oJ4yRFWRaRTtv1jmhyRDidmtsMRLSHfnu2dR9v33dc4=;
	b=WALYis9KV8ot5iUKnw2WdyGphdWmaS/ujr36H4agxk1nHvlrCJXnffzTy6tzILjAKt62
	 hniS6MNUKiEcOkpNuaEoQhEunHHlzn7Fl13ZqIb4ffCtTT/xDMc6M4xE0NjzGdbCXwp2t
	 EjW4P+WLhvKnFrzBwsbz72+PCAFk3kia5+9s7S2Br0cgGlrj+hhioJmL/o3i7e8/Thc8/
	 1wNYozQmPqOgYYxOvey6ANEOGAfJtjPX71of90xvvSjUHJvpgULxRiL7D2z/QBsfAXE9L
	 vXjK5W2pVfWNhG/MjZSpmkkYby878EkdmQ1HpImPw7XAHk8Tqfl2dOLdkSUVXWaU1EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ddzcwnTu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4781C606A31A;
	Fri, 11 Dec 2026 16:19:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ddzcwnTu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A192F1F01562;
	Fri, 11 Dec 2026 16:19:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797005958;
	bh=oJ4yRFWRaRTtv1jmhyRDidmtsMRLSHfnu2dR9v33dc4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=ddzcwnTuELxdU0mg9/LtRpj5axSaEPPBZIoGgfRfRoT2hnIIvAxZ5UuLtL/ZhjfHm
	 psonEi6Mlb1gl8UaIU227qeh1BtMfEcEgRb/FwfD1BiHuvFyGFIghsT+Y5RUScohyz
	 Zbrv7V7nr6T8FRsPS7LuvUAUF3R8e2XesKpc6y1+x3GK89um/vhlKmVgtzz/h0ROx1
	 jTI1xqlaJuJz0PMboDZ77MPGafNrTLwl4YI6pxvL//znI0ks+wUZf0udUtiX/FAfLf
	 PwunAgfM8zl4GdaQHAmN9v8uEice/DJw2lvKiKVxSZwfQJlBMqp7QQwexG4UGaCZ1X
	 MEcyJ5wCyLE5A==
Message-ID: <c7d610d4-2b94-4c03-84f3-99c8d17604af@kernel.org>
Date: Fri, 11 Dec 2026 09:19:17 -0700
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
Subject: Re: [PATCH iproute2-next v2] ip: xfrm: add IP-TFS mode and iptfs-opts
Content-Language: en-US
To: Andrii Tereshchenko <opensource@andrii.net>
Cc: Stephen Hemminger <stephen@networkplumber.org>,
 Steffen Klassert <steffen.klassert@secunet.com>,
 Herbert Xu <herbert@gondor.apana.org.au>, Christian Hopps <chopps@labn.net>,
 Sabrina Dubroca <sd@queasysnail.net>, netdev@vger.kernel.org,
 ipsec@lists.linux.dev
References: <b5e4c6c6-66cf-40d2-b62f-08806661ba0b@mid.andrii.net>
From: David Ahern <dsahern@kernel.org>
In-Reply-To: <b5e4c6c6-66cf-40d2-b62f-08806661ba0b@mid.andrii.net>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Review comments from codex inline

On 12/4/26 9:44 AM, Andrii Tereshchenko wrote:
> diff --git a/ip/xfrm_state.c b/ip/xfrm_state.c
> index db80a0e0..e249c323 100644
> --- a/ip/xfrm_state.c
> +++ b/ip/xfrm_state.c
> +	if (mark->m)
> +		addattr_l(&req.n, sizeof(req.buf), XFRMA_MARK, mark,
> +			  sizeof(*mark));
> +
> +	if (rtnl_talk_suppress_rtnl_errmsg(rtnl, &req.n, &answer) < 0) {
> +		fprintf(stderr, "the SA could not be read back; IP-TFS support was not checked.\n");
> +		return IPTFS_SA_OK;
> +	}
> +
> +	info = NLMSG_DATA(answer);
> +	len = answer->nlmsg_len - NLMSG_SPACE(sizeof(*info));
> +	if (answer->nlmsg_type == XFRM_MSG_NEWSA && len >= 0) {
> +		if (info->mode != XFRM_MODE_IPTFS) {
> +			ret = IPTFS_SA_OTHER_MODE;

[Severity: Medium]
Can this diagnose a different SA from the one selected by update?
On kernels with exact GETSA matching, UPDSA uses masked mark matching
while GETSA compares both mark fields exactly.

For the same destination, SPI, protocol, family and direction, install a
tunnel SA with mark 0x12/0xff, then an IP-TFS SA with mark 0x10/0xf0.
Updating with mark 0x12/0xff selects the newer IP-TFS SA through its
mask, but this GETSA returns the tunnel SA.

The resulting regression makes a successful IP-TFS update exit 2 with a
wrong-mode error.  The returned SA needs to be tied to the updated
object before its mode is used as a definitive result.


> +		} else {
> +			parse_rtattr(tb, XFRMA_MAX, XFRMS_RTA(info), len);
> +			ret = IPTFS_SA_NO_SUPPORT;
> +			for (i = XFRMA_IPTFS_DROP_TIME;
> +			     i <= XFRMA_IPTFS_PKT_SIZE; i++) {
> +				if (tb[i])
> +					ret = IPTFS_SA_OK;
> +			}
> +		}
> +	}
> +	free(answer);
> +
> +	return ret;
> +}
> +
>  static int xfrm_state_modify(int cmd, unsigned int flags, int argc, char **argv)
>  {
>  	struct rtnl_handle xrth;
> @@ -310,6 +388,7 @@ static int xfrm_state_modify(int cmd, unsigned int flags, int argc, char **argv)
>  	__u32 pcpu_num = -1;
>  	__u32 if_id = 0;
>  	__u32 tfcpad = 0;
> +	struct xfrm_iptfs_opts iptfs = {};
>  
>  	while (argc > 0) {
>  		if (strcmp(*argv, "mode") == 0) {
> @@ -463,6 +542,9 @@ static int xfrm_state_modify(int cmd, unsigned int flags, int argc, char **argv)
>  			NEXT_ARG();
>  			if (get_u32(&pcpu_num, *argv, 0))
>  				invarg("value after \"pcpu-num\" is invalid", *argv);
> +		} else if (strcmp(*argv, "iptfs-opts") == 0) {
> +			NEXT_ARG();
> +			xfrm_iptfs_opts_parse(&iptfs, &argc, &argv);
>  		} else {
>  			/* try to assume ALGO */
>  			int type = xfrm_algotype_getbyname(*argv);
> @@ -653,12 +735,25 @@ static int xfrm_state_modify(int cmd, unsigned int flags, int argc, char **argv)
>  	if (tfcpad)
>  		addattr32(&req.n, sizeof(req.buf), XFRMA_TFCPAD, tfcpad);
>  
> +	if (iptfs.set) {
> +		if (req.xsinfo.mode != XFRM_MODE_IPTFS) {
> +			fprintf(stderr, "\"iptfs-opts\" requires \"mode iptfs\"\n");
> +			exit(1);
> +		}
> +		if (xfrm_iptfs_opts_addattr(&req.n, sizeof(req.buf),
> +					    &iptfs) < 0) {
> +			fprintf(stderr, "XFRMA_IPTFS_* failed\n");
> +			exit(1);
> +		}
> +	}
> +
>  	if (xfrm_xfrmproto_is_ipsec(req.xsinfo.id.proto)) {
>  		switch (req.xsinfo.mode) {
>  		case XFRM_MODE_TRANSPORT:
>  		case XFRM_MODE_TUNNEL:
>  			break;
>  		case XFRM_MODE_BEET:
> +		case XFRM_MODE_IPTFS:
>  			if (req.xsinfo.id.proto == IPPROTO_ESP)
>  				break;
>  			/* fallthrough */
> @@ -781,6 +876,19 @@ static int xfrm_state_modify(int cmd, unsigned int flags, int argc, char **argv)
>  	if (rtnl_talk(&xrth, &req.n, NULL) < 0)
>  		exit(2);
>  
> +	if (req.xsinfo.mode == XFRM_MODE_IPTFS) {
> +		switch (xfrm_state_iptfs_check(&xrth, &req.xsinfo, &mark)) {
> +		case IPTFS_SA_OTHER_MODE:
> +			fprintf(stderr,
> +				"Error: the SA is not in iptfs mode; \"update\" does not change the mode of an existing SA.\n");
> +			exit(2);

[Severity: Low]
Can the read-back attribute a replacement SA to the completed add?
Another administrator in the same network namespace can replace the SA
between these separate transactions:

Process A                         Process B
add IP-TFS SA succeeds
                                  delete that SA
                                  add tunnel SA with the same identity
GETSA returns the tunnel SA
exit(2)  <-- false failure


