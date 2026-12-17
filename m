Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518428;
	b=jJQpQrMIC4boYX3UC7ZA3oDcXgF9tWGGcW2FcYDl5QpVoQY9Z7dQOVqV168JjSI8vQpt
	 969+CL7W/qxoSWTOJfDnoa3WtGox+uus7YBIkXSZIQSgVqRg4dybEWrLOvyS1Bhij1tKq
	 48CKHmNadecSnGFyFPlpSXImNtlqid8FYTphGp49iQybro0Z21ULwxcyKpwL2eMSwonsW
	 nqRX/mFgqXH6MBorO0ldboOE2zR0rCt8xQtHxCQ6yvBSoMAxdNeCySigaiEF4CSPaxIHk
	 DxAYdYPEuDagEpegRam9wwcwdwW+ff+g4EN10advumpjIcc7R/KtsKDFF3vQ8nc67iQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518428;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=M3DPmeKbpaUkDkpAdYhubgoItCRSbGmfZAPKIm8ZQnc=;
	b=R677nJTXuKb8FxW4vFt2b7SeryU/FsBAaSYnGYFYTrz0VHYh9xiNoaiOyHeAj4Hf7AwR
	 yEaLxwPQZnX5F7ncb8LV1zyzCPvv+NORVU38g8uKS+GEQ1XGJ4GYasoCKLysEbaISoxbR
	 0IV4MKTup/0UOeSI3NdhQRwe6tjtV3xJ6ltiZ64Sm+Tx9vlCiWMcFtkV+xZno0wLh8KeM
	 BO0GVND/xjDcixQu+I8upoqEJvFOr54to2AHjI3wdedrw6YU9qP/Mp6qBfg/BZu4AzyxK
	 JbgqTTSlNyXksFxrOLM/A2OcypNFPtNKPpt4CheXwOlnD9gWn56yQQ9APnOp1GbKodw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ElZS2tk4;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41CDD606A33D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 14:40:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41CDD606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ElZS2tk4
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4a7a3b29c11so364965e9.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 06:40:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797518426; x=1798123226; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=M3DPmeKbpaUkDkpAdYhubgoItCRSbGmfZAPKIm8ZQnc=;
        b=ElZS2tk4/Up4G/Q6ZOfoL94EzjjIwKZWrFP0XC8ytea+b5VixOse43C2LvogOe6JtT
         gcFdDZzsGFu1I7XvTInvu64oGA7NhnY4U+dbikAudh+FmcX7cV123G+gkxdeg/YHIXb9
         cvJd/wUFlBLQJ8seQm2Fwq1uI5nyq+Q/am3tSsDxij4MsA31Qe+bW2JJGBfTJVhgo++T
         hAyNxCIXzmsVH5cLapcp80Ng88hqYp1a5rBkpLXdoedKo4E02FhoPtHtgT3avKc8lgFx
         bSPCrk1MWoIbb8Hs7N6Kk7Q5udlrjx/WJev85e8kDqxmP/YEyh3J58sh33FzSKSxY45v
         SfTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797518426; x=1798123226;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M3DPmeKbpaUkDkpAdYhubgoItCRSbGmfZAPKIm8ZQnc=;
        b=P8ynr8fhplH9Sw+qBHRmF69+Pi2+e9URau7t10qt1Q0WVKsS8MHZ2UU7uOhXtOxK+4
         rD2AR3I3hrhxaT2FLq8ZttV4trDtR+pNeXcREregeqhkUwyrBVuM9Sfsq9HU7D48EvZ1
         ULvn17KpH0GWV8vtOdWQVo68oqX5wbkJH2xL7TvJRebojgmgxaaJCQKkUoiWQOU/XkT2
         XOJsIJBJnxeWu67uJwJVgfG8pwhezQ46w3HkzO8Rjh4odEEc8YrQRKjhCPhxrB892Yni
         D5QU2xxPRaNiNNBVrpBTLFSrwBZenhukhDbcPYczsMExRHrxhRqBN3HGmfKnvhBN1qSi
         8WQg==
X-Forwarded-Encrypted: i=1; AL+hErG0gugvZI5MmYrUr0yecUe7PkkIkvf35x4ztnqrqMbduEn8cv1Zdnx025c3uyDbw4CZ+Mcls7Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uFs0j8CajVTTbICIiZFx4/NOz1kZbSCRjgJEc3FY/4XfhcKz3i1
	IzxCtsIn+CBzv0JLNviD3yeJVWMwAM/L+OP9H96RJujNZwQbNk0Vpnft
X-Gm-Gg: AZFdTZfgJwRiArv0tyJU8Z88DIz/we1Ttz2UZplRAWPd41mUziwDCw5wxRoKohqobJE
	lQU6xB/0549KbBfPkQWt8yF2Ys7o8SO1MIlww+XY0kjQv2le7fDa/vo6rtx1lpyH+Tg/ppenzz2
	gap+XrPHMpwC+b0LFCJQL/kIzir2qpxMwysXePtrr+99Zv+tXXumItsmx3bDqGYbT5OkyOojBEb
	B1oCKMUdOG2IyAqfVICX8toXoJ7oPKblPtIoaq7FX128v160+2dfgUEwmj9zdwZIdUeVki1Dqft
	FXxkt8hLkColjQ5qssLHWmUYAcud+dnor7HT2mc2KhX/u03A2ucaopIECSAn4HzEjpUcgQuP5xs
	FqzG4Jc5v1G7QRCCJcbweZ+Ob7JEECT5Ops44tZo1OiARMRQss91mf7nZbCpbxU7mEQpbN7TmWl
	Pc65+Eupqhq/s9srQSoND/jKEX+QThE4NNKwpwRlIwLFVGwiJs20lQzi7QJ4N/TlsBeXJ0oKB7d
	SZ0T1uUWfuae1cBK7MrCAiuuVfeItQSdqyvjyykkZS/NWYABYHCVxDHG5x0MQP2I6IP+oTWx63f
	XVBuYR7X34guBWtucWPksjig6nVCmkmOARxdUaVQFww=
X-Received: by 2002:a05:600c:3f0e:b0:4bc:a43:762 with SMTP id 5b1f17b1804b1-4bd9e0a41f4mr33668035e9.1.1797518423499;
        Thu, 17 Dec 2026 06:40:23 -0800 (PST)
Received: from skbuf ([2a02:2f04:d204:2901:cab3:127d:5571:8ee0])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd93488252sm117838375e9.3.2026.12.17.06.40.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:40:21 -0800 (PST)
Date: Thu, 17 Dec 2026 16:40:17 +0200
From: Vladimir Oltean <olteanv@gmail.com>
To: chan luna <NicoleBarnes6102@outlook.com>
Cc: "akpm@linux-foundation.org" <akpm@linux-foundation.org>, 
	Jakub Kicinski <kuba@kernel.org>, "przemyslaw.kitszel@intel.com" <przemyslaw.kitszel@intel.com>, 
	"jacob.e.keller@intel.com" <jacob.e.keller@intel.com>, "netdev@vger.kernel.org" <netdev@vger.kernel.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH net v2] lib: packing: fix buffer underflow in
 calculate_box_addr()
Message-ID: <ayPy-NeQIz59V5hb@skbuf>
References: <DM5PR20MB2134B234F3251239A5187812D25E2@DM5PR20MB2134.namprd20.prod.outlook.com>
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
In-Reply-To: <DM5PR20MB2134B234F3251239A5187812D25E2@DM5PR20MB2134.namprd20.prod.outlook.com>

On Wed, Dec 16, 2026 at 01:15:15PM +0000, chan luna wrote:
> From: luna chan <nicolebarnes6102@outlook.com>
> 
> calculate_box_addr() computes offset_of_group as
> len - ((this_group + 1) * 4) when QUIRK_LSW32_IS_FIRST is clear. When
> len is not a multiple of 4, bytes in the truncated most significant
> group satisfy (this_group + 1) * 4 > len. The subtraction then
> underflows size_t.
> 
> With QUIRK_LITTLE_ENDIAN set, adding offset_in_group produces a wrapped
> index before pbuf. __pack() and __unpack() then access memory before
> pbuf and shift the remaining bytes of that group. Without
> QUIRK_LITTLE_ENDIAN, the underflow cancels during unsigned wraparound
> and leaves the computed offset inside pbuf.
> 
> Compute group_size as min(4, len - this_group * 4) before selecting
> offset_of_group. When QUIRK_LSW32_IS_FIRST is clear, set
> offset_of_group to len - this_group * 4 - group_size. Every computed
> address stays inside pbuf, and layouts for 4-byte-aligned buffers,
> QUIRK_LSW32_IS_FIRST, and big-endian words stay unchanged.
> 
> Found by code inspection and verified with new KUnit test cases for
> non-4-byte-aligned buffers touching the truncated most significant
> group.
> 
> Fixes: a636ba5e8682 ("lib: packing: adjust definitions and implementation for arbitrary buffer lengths")
> Signed-off-by: luna chan <nicolebarnes6102@outlook.com>
> ---
> Changes in v2:
> - Add missing CCs (Jakub Kicinski, Przemek Kitszel, Jacob Keller).
> - State how the bug was discovered in the commit description.
> - Update author and Signed-off-by name and drop non-code notes.
> 
> Tested on RISC-V QEMU virt with KASAN and lockdep enabled; all 92
> packing KUnit test cases pass.
> 
>  lib/packing.c      |  6 +--
>  lib/packing_test.c | 93 ++++++++++++++++++++++++++++++++++++++++++++++
>  2 files changed, 95 insertions(+), 4 deletions(-)
> 
> diff --git a/lib/packing.c b/lib/packing.c
> index bb1643d9e..8daf19489 100644
> --- a/lib/packing.c
> +++ b/lib/packing.c
> @@ -61,14 +61,12 @@
>  static size_t calculate_box_addr(size_t box, size_t len, u8 quirks)
>  {
>  	size_t offset_of_group, offset_in_group, this_group = box / 4;
> -	size_t group_size;
> +	size_t group_size = min(4, len - this_group * 4);
>  
>  	if (quirks & QUIRK_LSW32_IS_FIRST)
>  		offset_of_group = this_group * 4;
>  	else
> -		offset_of_group = len - ((this_group + 1) * 4);
> -
> -	group_size = min(4, len - offset_of_group);
> +		offset_of_group = len - this_group * 4 - group_size;
>  
>  	if (quirks & QUIRK_LITTLE_ENDIAN)
>  		offset_in_group = box - this_group * 4;
> diff --git a/lib/packing_test.c b/lib/packing_test.c
> index ce3b83d33..33e69bc3d 100644
> --- a/lib/packing_test.c
> +++ b/lib/packing_test.c
> @@ -364,6 +364,99 @@ static const struct packing_test_case cases[] = {
>  		.end_bit = 43,
>  		.quirks = QUIRK_MSB_ON_THE_RIGHT | QUIRK_LSW32_IS_FIRST | QUIRK_LITTLE_ENDIAN,
>  	},
> +	/* These tests pack and unpack fields touching the truncated most
> +	 * significant group of non-4-byte-aligned buffers.
> +	 */
> +	{
> +		.desc = "little endian words, 1 byte",
> +		PBUF(0xab),
> +		.uval = 0xab,
> +		.start_bit = 7,
> +		.end_bit = 0,
> +		.quirks = QUIRK_LITTLE_ENDIAN,
> +	},
> +	{
> +		.desc = "little endian words, 2 bytes",
> +		PBUF(0xcd, 0xab),
> +		.uval = 0xabcd,
> +		.start_bit = 15,
> +		.end_bit = 0,
> +		.quirks = QUIRK_LITTLE_ENDIAN,
> +	},
> +	{
> +		.desc = "little endian words, 3 bytes",
> +		PBUF(0xef, 0xcd, 0xab),
> +		.uval = 0xabcdef,
> +		.start_bit = 23,
> +		.end_bit = 0,
> +		.quirks = QUIRK_LITTLE_ENDIAN,
> +	},
> +	{
> +		.desc = "little endian words, 5 bytes",
> +		PBUF(0x11, 0x55, 0x44, 0x33, 0x22),
> +		.uval = 0x1122334455,
> +		.start_bit = 39,
> +		.end_bit = 0,
> +		.quirks = QUIRK_LITTLE_ENDIAN,
> +	},
> +	{
> +		.desc = "little endian words, 6 bytes",
> +		PBUF(0x22, 0x11, 0x66, 0x55, 0x44, 0x33),
> +		.uval = 0x112233445566,
> +		.start_bit = 47,
> +		.end_bit = 0,
> +		.quirks = QUIRK_LITTLE_ENDIAN,
> +	},
> +	{
> +		.desc = "little endian words, 7 bytes",
> +		PBUF(0x33, 0x22, 0x11, 0x77, 0x66, 0x55, 0x44),
> +		.uval = 0x11223344556677,
> +		.start_bit = 55,
> +		.end_bit = 0,
> +		.quirks = QUIRK_LITTLE_ENDIAN,
> +	},
> +	{
> +		.desc = "little endian words, 18 bytes, top bits",
> +		PBUF(0xfe, 0xca, 0xef, 0xbe, 0xad, 0xde, 0x00, 0x00,
> +		     0xfe, 0xca, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
> +		     0x00, 0x00),
> +		.uval = 0xcafedeadbeefcafe,
> +		.start_bit = 143,
> +		.end_bit = 80,
> +		.quirks = QUIRK_LITTLE_ENDIAN,
> +	},
> +	{
> +		.desc = "msb right + little endian words, 7 bytes",
> +		PBUF(0xcc, 0x44, 0x88, 0xee, 0x66, 0xaa, 0x22),
> +		.uval = 0x11223344556677,
> +		.start_bit = 55,
> +		.end_bit = 0,
> +		.quirks = QUIRK_MSB_ON_THE_RIGHT | QUIRK_LITTLE_ENDIAN,
> +	},
> +	{
> +		.desc = "no quirks, 7 bytes",
> +		PBUF(0x11, 0x22, 0x33, 0x44, 0x55, 0x66, 0x77),
> +		.uval = 0x11223344556677,
> +		.start_bit = 55,
> +		.end_bit = 0,
> +		.quirks = NO_QUIRKS,
> +	},
> +	{
> +		.desc = "lsw32 first, 7 bytes",
> +		PBUF(0x44, 0x55, 0x66, 0x77, 0x11, 0x22, 0x33),
> +		.uval = 0x11223344556677,
> +		.start_bit = 55,
> +		.end_bit = 0,
> +		.quirks = QUIRK_LSW32_IS_FIRST,
> +	},
> +	{
> +		.desc = "lsw32 first + little endian words, 7 bytes",
> +		PBUF(0x77, 0x66, 0x55, 0x44, 0x33, 0x22, 0x11),
> +		.uval = 0x11223344556677,
> +		.start_bit = 55,
> +		.end_bit = 0,
> +		.quirks = QUIRK_LSW32_IS_FIRST | QUIRK_LITTLE_ENDIAN,
> +	},
>  };
>  
>  KUNIT_ARRAY_PARAM_DESC(packing, cases, desc);
> 
> base-commit: e1a93c1918306748a44cba93fdb3acc0cbfc2c68

The code is correct, the tests capture the bug well, but I'd drop the Fixes:
tag and reroute to net-next, because there is no impact among mainline
users (no one uses only the QUIRK_LITTLE_ENDIAN quirk).

Additionally, while reviewing Documentation/core-api/packing.rst, I
found two more unrelated layout issues which you might also want to address.

  No quirks:

  ::

              31         29         28        |   Group 7 (most significant)
              ~~
              typo: should be 30

and:

  QUIRK_LITTLE_ENDIAN:

  ::

              30         28         29        |   Group 7 (most significant)
              ~~~~~~~~~~~~~~~~~~~~~~~~
              should be: 28 29 30
   24         25         26         27        |   Group 6

With the above addressed:

Reviewed-by: Vladimir Oltean <olteanv@gmail.com>
Tested-by: Vladimir Oltean <olteanv@gmail.com> # sja1105
