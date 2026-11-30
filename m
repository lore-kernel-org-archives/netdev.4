Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796000464;
	b=ks+hMKTsHQVvJjaERctr338VAzu3WFbFWFRTPCuIX4h1/NjW7JL2zgOWvXIzE3aGTW8Q
	 9fLRs0faDqmelp13ojhiP7ravANb7zvFxWH4/LxPxWP0DOZW9pu2mJRTWta9YzZRvxnzV
	 SYmYs7rzf+FdBnL2OrYFvN/XLnRZKLM7fMBB9MpLVg8+VplgFlb9V8yfNErW8v9JkVazl
	 VUCCRrAGrvjeJzqomHfyNhIefPE6iJtSOcOBYBmARmXFINJkU/0E/MMh3N3Dr+m4mF7D0
	 IytS4zWF2fxOz31uN+RqQSWuHTrrFWwzJAR96afPli39f6RerFR2M0/KZ31YYfTfCPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796000464;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=3rNNQArHAhMlvWGskUy57/mM78v2SgfaU7dA8LK82t0=;
	b=Gdf5XDbbNQBmS7qJD+uhIwhITLH4E4MopHiF4Pa3KCvQs6WBkizGQ81TjTFZl9H1YVff
	 FjFTv5EQxjsngKB7m6riQf+XWFFdA0stdXx2ttAl3EupGx14DdhFkUItN+BTDyC9px8Mi
	 BOGvqmHzQIKwGzlGh/Yn73yMRw2z/KkaDHn4WS3sf8vgtlM1rh1TUK8vcb9DiL/Kkbbp5
	 ODSKvYD0MZWRUUkTJWPSr0nPKNuprP9usifEyclgR4z37PXkf2MewIutP3JXvHawr/x8E
	 kNeywgucFlNwJP0/9Cj6AlTQSYoGNNjwjZ0PYvh67s3QEM1RSIIZG097znJrJENVjYw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qAvJ5FFv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70CDA606A325
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 01:01:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70CDA606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qAvJ5FFv
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c513a854320so652318366b.0
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 17:01:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796000463; cv=none;
        d=google.com; s=arc-20260327;
        b=n8HYQMZW70XtUe2oAF/rMx0CH05nmpIAxIJqq7CIXuGl8yHbc3WQAYsYO5SjLjYjf8
         EEHtEJyPPnmkR+G70nb0Bfhn5s35F1Mjd/dHLmPDP2JL6gCE48mQtQfGDJ+3vYOxbUhx
         60zHkpzfBtX/6Z4nFjKOa210IkEl0ht7bi2EHKt8R3n8sjdeq2VL7ADp4mR2hMMsX1/5
         NLfIRX8xF/AA4/nDVZr8sc94KiBtObsmQ4eOh8wgU5ILURJNFDflcWB/CF/U0Se4gjrs
         MIovrzHNmThRLcWHsKYVBp9TmNU+2qqFyNB8A8V0uqjnp38GzA68S9pBHhTLTh5a/1zX
         3KLA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=3rNNQArHAhMlvWGskUy57/mM78v2SgfaU7dA8LK82t0=;
        fh=MDkFMUKO0SS0sHK3AyaDt+kArLa0SneKp3taJo/nrVY=;
        b=F4RdJ+CUyEl8/dbJRYXDhWk6EDOciJTML2N7BXm1Mxm7d3YzZA3MdCeYFBGADP+O1N
         9Xd5QwkZMCIBj91ZatI8XAPOEmJgugccv4iUxwzvfi9ElEKmz6dztb3VifaHlM4QyZLx
         DPXlEUf9svqCBaU9J1iPf0ezci2q/7HDU9i0eTHF46zZM2KNjN2FnccMATwJsvyYovSt
         pO5wJFcH77keYImhf8tCG+ImRM0lV5PN2pVUbHcngz1FRIiQyzKo5ahPNbmrypzFN85p
         HD6vXjcjRPaYoUUZoIQQZlclhF3wAL38aJsai5JGGoVr+d28OQfr2WNAMqPDgdHcXyDH
         RcjA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796000463; x=1796605263; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3rNNQArHAhMlvWGskUy57/mM78v2SgfaU7dA8LK82t0=;
        b=qAvJ5FFvVDV1g07mtZYAWRFfsesltqnZ7cH2z1NxHITI7H7Wx/gUCLdLc+B4pPE2UZ
         XersvAsPEB58Et3c7OIpboH7Fnt7i2O5JIPvXijgHRY7S+cDkL9FPmXY55OfgVedNb7Z
         2gd95vpX0hibRkQD/OhJ/+qy8nzdexKcu2jWfXoM2iatmFIaat1n87mPcEo4VEkD7kio
         S8Y9fvA5b9+N/zyt3R3R+MUeo4M+nQ3xYf7vGOrX+Dy1aVCOKXm5T0t2/3ZFZeUUPONz
         hL0DY7Y4rKsTSMfFMPaJp3gRDvfY/IlKa5Vcw+Nj4zEd6ts/Uo763tJkKAF+84V4dn39
         IIyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796000463; x=1796605263;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3rNNQArHAhMlvWGskUy57/mM78v2SgfaU7dA8LK82t0=;
        b=iqo5AWxsc0m8TIlkM62rvmT5Ax0MMHE7+uEl9t6Wz98dQ+tB7M/ocEGD4hkMpVGQG6
         DxTSMVjw1RzWBeiTANGKn0UxlLDasrpjpkfBHMerOdmQ6shMh3m8OrtM7AtrObsVm743
         9DUvXQp4aivCbETzmSbYAWZRWYymMS7NfrWA8qHOeTpIYo1scpMlC+zrDN5wMf/mwRBT
         eP0/+c8iZFcslx/OVCNRRxfpGTpGMme/XwEaCWLurqTqcuwo++RFP3P4q8IR/RkK+T9X
         TAu1zfQRXC2VeOo5mu+uNf3Fdl8cOeeBD4UzprvDTOorRl1AV3sKnwMdN35cozMrBShV
         8MWw==
X-Gm-Message-State: APuU4Z/i4gf9dsVHrbdssedbnsC1izaXkz8LDhTbKfjxGc2Obmm4qiCT
	eVRw/XQHDmqm5law5YFybFY0udUlA7i1CxHwvOwEOItLZWsNv7FjghW9+i7Ux/5JI6ljgOgAVNE
	wVp/KnOIXwiHSAHiKJ7YE8YItg73hY4XEsi6N
X-Gm-Gg: AZFdTZdYmXwyR3UrvLsseiZK1djNWIPssemqZ2ToLyY7CJOX69BxBS2ZQWqkfE40Lbd
	8wSGE5y4isb/5OoTVms9EPMVGuYCUjcUV62MKK9zLVg9JeQHy3SPViLdesM5ReUziP2RH/Hyls2
	hAt+TFxfrqav45QLw3CzBcz6u8vro9jjZjnNXPghAi/LprYB82M9FMx+KnN8aA2f2A6HGVy0b/o
	O/JA6Gmd3bfduHz8CDJwsvu1pV2FoNcGZlP1qsyXyDmzpJhLwSIl8s4RE3GVmko9GQiqHmvt8mg
	41VpgWx5VrxR6skTdKOEsYNK40Gbn5Lwv0u95IxL6UHYe9Tv4wWCG1fy4EDkGOMuvlqAs1HfjWv
	ZZRtyNxmTghslj881+nBGDB+bfVNRyietNgHrPRCDkXmcTaKgr/kIYBuHQhVcZqZLtVaB9THZTl
	aj05rTeqN/PYm9w6FLiEy1Yt4tHgvekXJqqZfySl6zUGdz1eH0y9B337iyNtKppGswkcc03dBCa
	JwLZ0NyhP/sSV35
X-Received: by 2002:a17:906:1689:b0:c33:ae8b:817d with SMTP id
 a640c23a62f3a-c513ab2a087mr2125116966b.46.1796000462710; Sun, 29 Nov 2026
 17:01:02 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130004241.4025907-1-dave.seddon.ca@gmail.com> <179599973917.3305.4944259343041683692@kernel.org>
In-Reply-To: <179599973917.3305.4944259343041683692@kernel.org>
From: dave seddon <dave.seddon.ca@gmail.com>
Date: Sun, 29 Nov 2026 17:00:51 -0800
X-Gm-Features: Aa3M54o2539OFWWkPrw8fx8gObVyHKYuj9f_pAfh3gClgff4cwxeKZ5EQ1zA4I4
Message-ID: <CANypexTwG28H6r9MLZ1r-HKEAHCR=ebDyfkwfRaNSfyQTLa8hA@mail.gmail.com>
Subject: Re: [PATCH net 0/3] net/sched: fix the add notification of matchall
 and cgroup
To: netdev-bot+sinfo@kernel.org
Cc: netdev@vger.kernel.org, Jamal Hadi Salim <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Yotam Gigi <yotamg@mellanox.com>, 
	Thomas Graf <tgraf@suug.ch>, Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

G'day,

I discovered these by porting parts of tc to Go. I was running tc
commands in a namespace, capturing the netlink traffic with nlmon, and
comparing the output against my port, which highlighted that these
notifications were missing handles and options.

Thanks,
Dave

On Sun, Nov 29, 2026 at 4:49=E2=80=AFPM <netdev-bot+sinfo@kernel.org> wrote=
:
>
> Hi!
>
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.
>
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
>
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> --
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.



--=20
Regards,
Dave Seddon
+1 415 857 5102
