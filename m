Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797040821;
	b=w8jHgFhO9gmuf/WjHKal0RcOfy4dBHQtP3Df8xgaFCEzcIGcOLz3lJ/BXlYrpayCUET/
	 UHM4WkI/eX3UYWCEi2ysfwISZApkdqklFH8Mv4CD1SkZPDThPJPEE4Y0tGN58n2TdNUwU
	 AbBZkT0Q7duHs3dXhYLwRjqWl9HwqNLxCM1eqhu3+NDokbZVmC8umqr2xZYtdafty2zbk
	 QDXON7+wPhIsbHBlG9npbeeF3uyn3asyXZKsGgJ05bXM3AJFJjamRBXF0BBaOPDgky3xQ
	 X/KFV8AWrvjer2dUCjjeoD2QAPEB82ZfxZqesERFTuJDXxgHPplT8Ve7+YMp6G//1Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797040821;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=5Gh9pO1tr6Zrm3bzHgLQcaIpYCtshklbMdlSsDvN3pQ=;
	b=UJ3pNwrkTB40Owxtv2r6U4chdXqXaXuCsDM0uZV3A39vy97ir7x3PQRYIfUA9M1CJQnx
	 IgipuL68+ZeruEm6csr6dL6oWV/bAULgYGkhkXFaiXRR/AuXg0XMgiLRBHu96pydfNkWO
	 LqfBB5RDpO6v+GAYo+wE91bNCpifORONArizlqucUACUBysbNdw2sELJN10FMwhyqaXsb
	 o1lYI7jg5HgXpuRPD6Iy5ZTO25Po9yHevyORjehxAqsX0ywNfYjunLlhhDFZ7kD3Bbduh
	 YHRkVCI7yOCP6HpQPjkufpO0amXihZ6fTSRu9thGnGfv90GjmNT2+NyBiaSwHUJp3aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QccopT8O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1DE9606A31A
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 02:00:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QccopT8O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60FE21F01564;
	Sat, 12 Dec 2026 02:00:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797040820;
	bh=5Gh9pO1tr6Zrm3bzHgLQcaIpYCtshklbMdlSsDvN3pQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=QccopT8OYxAxd1dA+5+FXLotMLI2dgXOHVRWX1RsceFivWFisI8pAQFGFpTbJ+3Qq
	 9ySTQQCo07l2sIRWlHAeHBgdFHQ0Z7Eaj6ybITXWUzCsb6uMMt2YK4swWnmeSOzltB
	 Z2C0OuMOIUa+EPGgCAQo86N3cvfIhnM98+SZclL0BZxmpzEw/FU+80v+olNVJeiZ10
	 Nz4RXQ2ocNzGBsIWy5PDVenifTcjvzFYqy7QQ2hL0Wp/WIYPBEkCa7+myVDSmkmZMi
	 MmaBRJQL++7kanLAayiD2/zusn60NLHDJFhnNdvxfCTQrR5LgKdZyXtviIepQ1Pxpl
	 rPfjOmwmPZoew==
Message-ID: <e38f0a74-cbb1-4fea-8cd7-b4ab5ed05377@kernel.org>
Date: Fri, 11 Dec 2026 19:00:19 -0700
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
Subject: Re: [PATCH iproute2 0/5] reject rates, sizes and times that overflow
 or are NaN
Content-Language: en-US
To: Dave Seddon <dave.seddon.ca@gmail.com>
Cc: netdev@vger.kernel.org, Stephen Hemminger <stephen@networkplumber.org>
References: <20261203064014.2272012-1-dave.seddon.ca@gmail.com>
 <d2d2abfa-1c42-4261-9604-f75f378ed909@kernel.org>
 <20261212015216.1492915-1-dave.seddon.ca@gmail.com>
From: David Ahern <dsahern@kernel.org>
In-Reply-To: <20261212015216.1492915-1-dave.seddon.ca@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/11/26 7:52 PM, Dave Seddon wrote:
> On 12/11/26, David Ahern wrote:
>> these no longer apply to iproute2-next. please rebase. thanks
> 
> G'day David,
> 
> No rebase is needed. Andrii Tereshchenko's series that you merged
> (b52a59c6, f337ebd5, c22bc359) covers the same cases. I ran my 35 test
> commands on iproute2-next at 4ee530ba and they all give the expected
> result, so please drop this series, v1 and v2.
> 

I was wondering about the overlap. Thanks for confirming.

