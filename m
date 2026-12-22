Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797941086;
	b=FCewqBHFyuzJJ2x+j/xuVV1KaBAug6YcWFRG9hixaLuXYyBHusmH4lvXGp51tzhd0/ad
	 wDUEe+wAr5GPfNZ+ZerDAG2chdlgvFX7jlhcwcGHYNNe8eiN+f5IhO8ErM3tqJUJFHrfi
	 5tIJm/Jp9DNycvS1X58sELBowgnOFYShwYq01En+reAUXRb5YxYTsSaIsTSW7WvXkroUk
	 hLZivKcZyQdVFZ3FAFGFpfTxjQhRzrxXSwfz35qM4l1ZcV9EXs9K9SRQhv4GrHR0L3tzk
	 BfuEDmaDQcFGhRYqiJPlQWEPCa+xWcFhCCpPiA1QJ566lFSB232K8RNXVyaPa/UYrWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797941086;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 From:To:Cc:Subject:X-Mailer:References:In-Reply-To;
	bh=tJCaaft2s88XBomnh+beXb9ywxQqIe6at2DMiMLyqeI=;
	b=SfFzOjXijlpmrifct/OnUZWnH6MhXPClM7z+gTWOKZ0+e14ATxOz7JuVpGaR0z0g4rAx
	 Bek/leG8qelPixinfleiRpX6QBbDSnaEiaLuM025sKyIyCMDD2v2qsi7F/w+pICUQDxLb
	 PUxH+JAgee1zxF2ER9ByDA6S4T7cfaQXgR8c2MDFmj5gOR+lDviFKj3H+c+9CmsIwmhtB
	 eaYAkqmMIVLKYF5DOVNfQWgk1QV9mErtGsoPLOrlGCY9DI4MLUKWjXkmcR3pDf6A+nM6I
	 50majCMIxaRQx0F92LFHp0+pZpGEcYccJjpPRQ8HYlZvnPgrBEdArHxqTJf75/oQJ6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T97j8Hmd;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FD59606A31A
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 12:04:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FD59606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T97j8Hmd
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-94bc68130cfso61795085a.2
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 04:04:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797941085; x=1798545885; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tJCaaft2s88XBomnh+beXb9ywxQqIe6at2DMiMLyqeI=;
        b=T97j8HmdMkJ7Jn8R157OA3mtukAvD6gK7KBpqeNCE+0tXvsFf9Axv9LxxzjRH8SBVG
         FzdC5+nEWuSDEJE+SjPzpzRmqG8+F/xXawA9F0hinAKtyIJ0OKXlINehFQUY5Z0WE2sU
         UF5CgVhdTPsnrg2CWeR5AwQtwWIigw9sbCCmeS9NyN1iqgR7c8c/ScuErEhvDQbkZTY7
         xLMsHjFOyTP8Sp5xzT1SEfxrixRU+a36sSKvpDwuIKAzdfa5Xmi9SQLgFkA0gDxxjfbW
         ZxYNagF1gutBzoPC5eMnfPYTQzYsk/g4NLfTFCh42hxMuK5K7SqdaY5P61Rno806u6jN
         2SKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797941085; x=1798545885;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tJCaaft2s88XBomnh+beXb9ywxQqIe6at2DMiMLyqeI=;
        b=oLzxTwOnIu9okCIVraioA+Y5Oeo5Bj4qkuqd66PDW9XPNIkb71c4ABKsJWrfjuwzDq
         u6WYLVHKd/O1R/lJBzIxFXq4xFEWDzyDQUcjMyMSveJCu8AUsPEsxJyeMiniqFlJKlDA
         d5XEPjOHVNAmuepQCnFpkKKKRgBRTfsHG8cTLVctpS+3sHqkoW9V0LLVdaryauychTJg
         qbJMjqW/dipW/XYN7GGKnoSALavDppXAPkfddreCKMwLnGKLL5euI9cwPjzWHGJadrZu
         MyVG/ogfJNABZPWHoBw7ef3QKpQkhPIi0uoGJJ3iC0cb3vbTbgwqy7ADqOhT+gX+PooG
         G+bw==
X-Forwarded-Encrypted: i=1; AL+hErG7D3oYF8DTPDGnZ8p96D6eXEse1njqHUG/iY58NEAtVgvUPiHe9P22fSPnH3mSyHVJIRwd3Xg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHsrkb7vNYDgRT7PGcyyKAm5UQ4Ww76mSX35TKcwii6L9KKCAfp
	8dBBETuAEucI5+fufO7O5HxvfMuJ13b3CD5v7bGiN8FzZPA+Cp7y9cCw
X-Gm-Gg: AZFdTZe/h03xFR/g6p0WIsMl0G3FKhOvWw1KA/Cjzm+4Tx+yBM+u2+7Zu1WrN6sPI3J
	i0GdvtI8Bhtfv1XOxXkYm+KJshfjFmc4gZw6euZfHaaAUoixAz81E09OHJlEkJ9PlEV4gwLlkAP
	au/Bs88ZavjDnVqm/pBiIKcZkWVLm79At3BJqNLvTSnE0hENzxdbHbmTnloc1h8LSkLacdfzCC2
	US3KesKYPE3ca7zNgyO1KWp7FRzyhlikQvK/MTPN2/GxgmmpbDFgZqh9LwWpLPfdeuD6+AAwz1l
	2iejnQAOdAcvJyuflTLEgdcw5EYwpCfwgf4SnYq7tQt2AfItMU5dlqP/1KQJLE4jw7WRpEBgaf/
	nQmO3zfVVJ678m0AsjlVibMQeAspeZoJc6fFRM3BiEqYMD/571qrgqbrHB/tte9FxXzkX9ftjG9
	gJRNlIJQlNpeZhPcUeRnPKNwQJ20Ozl96qWMFdNzvPEbjTkEPPNuH2VB4pX2LVc2bD1p+VyX2bi
	918+3xnMtyF88l2AqUTq+y0DDPqX2jytMNn57MeU7iFfrw6nUaNQebBm0M+oGEGAR8dlnxVNdsn
	NV8PhPNYll5+pq/Eshyi6lKuzy0jd6tE/lOf/sn9dfXf8sRy/LU+bbI=
X-Received: by 2002:a05:620a:46a1:b0:94c:b03f:1e7a with SMTP id af79cd13be357-9562c6c7668mr308620785a.33.1797941084560;
        Tue, 22 Dec 2026 04:04:44 -0800 (PST)
Received: from localhost ([2600:4040:9399:4000:e553:72e5:7d37:c7ef])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dfee9c40sm792487185a.34.2026.12.22.04.04.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 04:04:44 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 07:04:43 -0500
Message-Id: <DNR8X76CIGUZ.2WSDS1O0HTSZS@gmail.com>
From: "Daniel Zahka" <daniel.zahka@gmail.com>
To: "Daniel Zahka" <daniel.zahka@gmail.com>, <evangao.dev@foxmail.com>,
 "Willem de Bruijn" <willemdebruijn.kernel@gmail.com>, "Jakub Kicinski"
 <kuba@kernel.org>, <netdev@vger.kernel.org>
Cc: "Bhargava Marreddy" <bhargava.marreddy@broadcom.com>, "Kiran Kella"
 <kiran.kella@broadcom.com>, "Akhilesh Samineni"
 <akhilesh.samineni@broadcom.com>, "Eric Dumazet" <edumazet@kernel.org>,
 "Paolo Abeni" <pabeni@redhat.com>, "David S. Miller" <davem@davemloft.net>,
 "Wei Wang" <weiwan@google.com>, "Simon Horman" <horms@kernel.org>
Subject: Re: [PATCH net] psp: restore psd->generation when key_rotate()
 fails
X-Mailer: aerc 0.21.0-threadmapfix
References: <20261222-b4-wave1a-psp-v1-1-d4cc416fc89b@foxmail.com>
 <DNR8RS40N8UM.2I3NBC5VRHPGS@gmail.com>
In-Reply-To: <DNR8RS40N8UM.2I3NBC5VRHPGS@gmail.com>

On Tue Dec 22, 2026 at 6:57 AM EST, Daniel Zahka wrote:
> On Tue Dec 22, 2026 at 12:16 AM EST, Yu Gao via B4 Relay wrote:
>> From: Yu Gao <evangao.dev@foxmail.com>
>>
>> psp_nl_key_rotate_doit() updates psd->generation to the next candidate
>> value before calling psd->ops->key_rotate(). If key_rotate() fails, it
>> returns without calling psp_assocs_key_rotated(), incrementing
>> psd->stats.rotations, or restoring prev_gen.
>>
>> For drivers that track key generations and can fail rotation, leaving
>> the candidate generation in place causes subsequent Rx associations to
>> use a generation that was never rotated.
>>
>> Restore psd->generation to prev_gen on key_rotate() failure. Verified
>> with netdevsim by temporarily returning -EIO from nsim_key_rotate() and
>> checking the generation returned by PSP_CMD_RX_ASSOC.
>>
>> Fixes: e78851058b35 ("psp: track generations of device key")
>> Signed-off-by: Yu Gao <evangao.dev@foxmail.com>
>> ---
>>  net/psp/psp_nl.c | 4 +++-
>>  1 file changed, 3 insertions(+), 1 deletion(-)
>>
>> diff --git a/net/psp/psp_nl.c b/net/psp/psp_nl.c
>> index cdfc2d72f..1c9e2afb6 100644
>> --- a/net/psp/psp_nl.c
>> +++ b/net/psp/psp_nl.c
>> @@ -511,8 +511,10 @@ int psp_nl_key_rotate_doit(struct sk_buff *skb, str=
uct genl_info *info)
>>  	psd->generation =3D (prev_gen + 1) & PSP_GEN_VALID_MASK;
>> =20
>>  	err =3D psd->ops->key_rotate(psd, info->extack);
>> -	if (err)
>> +	if (err) {
>> +		psd->generation =3D prev_gen;
>>  		goto err_free_ntf;
>> +	}
>> =20
>>  	WARN_ON_ONCE((psd->generation && psd->generation =3D=3D prev_gen) ||
>>  		     psd->generation & ~PSP_GEN_VALID_MASK);
>>
>> ---
>> base-commit: 8092f60a2062c617212ef365fc78259a89286a02
>> change-id: 20261222-b4-wave1a-psp-6f7f3cf29291
>>
>> Best regards,
>> -- =20
>> Yu Gao <evangao.dev@foxmail.com>
>
> Fix looks fine. At this point I wonder if we should just give up on
> trying to suggest the generation and then mlx5 and other devices that
> don't support generation bits can just do nothing, and then the devices
> that can support this have to fill it out.
>
> Reviewed-by: Daniel Zahka <daniel.zahka@gmail.com>

Sorry, I forgot to type: this could probably just go to net-next given
that it isn't actually reachable with any in-tree driver.
