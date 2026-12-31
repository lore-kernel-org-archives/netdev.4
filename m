Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798721689;
	b=ApsUh85VA+pJ3IdYOdCvxYW92ALomQAvYY1NXuPn2384XF2WfBrS9rlDnz3rcju78Z9c
	 7PGvG+50SK/M/c60UpTe2ZG0v/i7jXV9f/ng1NJX7v4M5M7hHwzHFoOz6VYgNAAkcw1Ig
	 1fb8fYADsoSvthTaoH5Ui7OjP3zUFtmQZn6hctIb7R7NGovG1+SePMShrfMNyo4lBZB24
	 9s8r2JUxi7ghS4ueTyXKS/8jV69HxhGhOWo/kEWX1rVZbY7dlAnSUFaWYSSWsVBYJbQRS
	 bePqn75ytoLgoq0kPE1o5c8GLjMfIvMJbWqomMo4jtT7IGQzsQYkltGc5HGUBvylehw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798721689;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:Autocrypt:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=JjQjPT30N6VRMEXaIGywfldOt72YlSVBv3vIMy0WMmI=;
	b=ERE+84xg4LhuIxfVLKZ6rOeKKl/rTYvKEQ1CKr3RtEQUMzw3lrUn1YvxDuQRepRdg2SK
	 rtNrE9Y1RTbDLcX0vfkhr+Dtlw7XFdiD9sDx6d0NiAksvhlcuvuEGOH37gjsJ49ANrUFt
	 4G3mFwbe6LjMr/IoORsxdZwAFBtW0ER8j77eVe0hnOkDGPVJ6plQHij5CmRXbht6fHL04
	 taWNJ2bcmh8Ow25G19R5Umd9xJ94ylVKLfFP0WsHu7RD0GNF5/bGe1k5xbz3Su5Bdqtcu
	 1nQZAtNK5BmQeGpZazt4IM+zoXG0b2AikBYtbeX+Zni7dtrBdQL3Yz8GyO2aoip5eJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FkX6e8N4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 382A6606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 12:54:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FkX6e8N4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA2061F000DB;
	Thu, 31 Dec 2026 12:54:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798721688;
	bh=JjQjPT30N6VRMEXaIGywfldOt72YlSVBv3vIMy0WMmI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=FkX6e8N4mfnHCkw6z8qr/bYYyiGpadGd+tVzS0AAFsGXyo4VCOtHpmuWiRUR3lw8K
	 cfoj/mZ1fTfzpHVuDaYMGe75wfA0MQBdi2PJ+oZyBHgMu83VgzGUcZejXs7HAf43D7
	 0/dhaogBnJnFR1nvou8AfQlX7FtDKVG11o+x4jwA+iv65pRUcjFSeqMNNBtCWvP4SY
	 sHASYLL8GRYpV3MBGjmLV8KD64+xnrTJ7z1FjXStCmiSmQziXEeBE4HLyXRrCEL5Eu
	 5bgKVqwsB+lx+zjeNRx9gxR/xKLVzG0xHzMxkcEUzeoWAJRs5lUdgTRQEC7DzshW1v
	 wx2b08hvmGlXQ==
Message-ID: <bb08300d-04c2-4e71-afbb-c4abe6ca0e42@kernel.org>
Date: Thu, 31 Dec 2026 13:54:46 +0100
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird Beta
Subject: Re: [TEST] Intel ICE remote seems broken
Content-Language: fr
To: "Pielech, Adrian" <adrian.pielech@intel.com>
Cc: Przemyslaw Kitszel <przemyslaw.kitszel@intel.com>,
 Netdev <netdev@vger.kernel.org>,
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
 Jakub Kicinski <kuba@kernel.org>
References: <d23dcad2-0829-4a71-b69f-d08207cbbfc4@kernel.org>
 <8788d322-f937-4ea9-a790-b0909047ad93@intel.com>
From: Matthieu Baerts <matttbe@kernel.org>
Autocrypt: addr=matttbe@kernel.org; keydata=
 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
 lzVbFe7fduHbABmYz9cefQpO7wDE/Q==
Organization: NGI0 Core
In-Reply-To: <8788d322-f937-4ea9-a790-b0909047ad93@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Adrian,

On 30/12/2026 20:28, Pielech, Adrian wrote:
> On 12/29/2026 4:29 PM, Matthieu Baerts wrote:
>> Hi Adrian, Przemyslaw,
>>
>> I hope you are doing well.
>>
>> It looks like the Intel ICE remote for NIPA is broken:
>>
>>
>> https://netdev.bots.linux.dev/flakes.html?min-flip=0&br-pfx=net-next-
>> hw&ld-remote=intel-ice
>>
>> Either a command fails (ip --json addr show to 192.168.1.10) or no
>> results are sent, e.g.
>>
>>
>> https://netdev-ci-results.intel.com/ice-results/net-next-
>> hw-2026-12-29--08-00/ice-E810-XXV4/toeplitz.py/stdout
>>
>> I just disabled the remote on NIPA. Do you mind looking at that and ping
>> me when it is fixed, please?
>>
>> Cheers,
>> Matt
> 
> Hi Matt,
> 
> It looks like something have glitched in test setup. It should work fine
> again since net-next-hw-2026-12-30--08-00.

Great, thank you for having fixed that!

Now re-enabled on NIPA (with the same ignored tests: gro-sw-py +
stats-py on i40e-XL710-Q2 and toeplitz-py + uso-py on ice-E830-XXV2).

Cheers,
Matt
