Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797689454;
	b=uo1dVc+S2a11nvlcDkwQwnoMryVIUld/hT1U+IceaLKTr5BG8A/N+MNMeACwM5YTx59K
	 zCM5vS4HBWj4SMMQca+RmjtbtG/5m/gm/9R7DyiOaySDAUHeJy1NNDiDW+ljs8+goObdt
	 oEvzreCyc0w5z/HNBUkV5CW7OYItmD/Gcq1lTdtgk4i1uPzPRkSn552/cHsKPDjQ5JlTX
	 RPfLUaDGP4OiizXx2PBbb6abLHczg/8E/18jYRERY5eF4shZfQvnNH6NtkNRqFDi3Hl5y
	 CmSSHSHemRKmQv4fF5i6bWF5iAXG8gepf41v7pP0EQDshMXZ7GOxd9iSMSSjoLcBK4A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797689454;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=nlUHHmxnu2jBo1Ele3zGWKWBLJzkRuYRK5BB1Rbl13g=;
	b=oqK29tCmbYQmKYLU50u+3j/cZQ/0aNKoV09tsqSWITZm7M3cGwfoozoWTh8ovg+1/WPS
	 8QyBLXlEiFubimF7A6NLyqFtiihkO2qOPn85bGJII4WVevVoqDE5WY51aU2ZZpQAqSb7e
	 MgWFz3MekMTAlnPsRHvodDuEgnK+JTrkvZQ7Xjuh1mXkciI3Vs9IeXGKy38pxMI7MQT6I
	 9+58jEP72CKO8PycmvyLlVCjGPt/BflaBqV2C3eXQyL1x41ltTtHDEFcCugefhHxtX2gc
	 DQ295AATL/9AfQxGieGPAzJv1Q0D34kqbamuQdxsGfZnLMDc8cisVy/xQQNcz7uLxtw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a8nvOKpK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.181
Received: from mail-lj1-f181.google.com (mail-lj1-f181.google.com [209.85.208.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B911606A32F
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 14:10:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B911606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a8nvOKpK
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3ae5ab4fcdcso27771411fa.3
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 06:10:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797689452; cv=none;
        d=google.com; s=arc-20260327;
        b=syUznaSefswivmg5n3p/jREsjS6Mr4uMqpYgrBz+mGy536cCWnVvGPzzy5rD6NUeDn
         FaRO5Oxuw0zxRXHoQpP+Ss1rzVX6GJf5BYUG6yzqnrQ7BFLygmrwpeAsqXQQgOhoNeW4
         k/VdjkzN+D99CAQBXABna7oAp0GNAIs0piaOlUXUGkbrBO6TpBjLUuLW8BtmIIkAJ40N
         LOHdpLAlmm6bC4L6ymltXsFB2GgtHo0IpmM6BbPtWxQ9ayo1Vyd/f7MGmxZ8pjVaeVqG
         9qMBjQwOjfFyILY4uZ/Zn3178Ja2tlguLVsgXUpIUQLh0WqG6h0kIB+Q+/HhEoeuMpj6
         peYQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=nlUHHmxnu2jBo1Ele3zGWKWBLJzkRuYRK5BB1Rbl13g=;
        fh=7Vf+G9whd0pDY6ELHzlqzehY5etFX0zFPx4hVkQzFqU=;
        b=c3Znlf+5UdfBBdE3CbrqYiYmMZW9/jfyJpP917CQazsAp0vRv01IyG3pL3ImbkOEtG
         u9CJ3kWSvGjJ8dsnJMUf8/kr5YUL1ly3lal1LwJXTZaYXaoVvrswGqcCG6ONz7VTlmxA
         pp5yya1lEO7RFMKeSgnnh5KWB+QMCOfgG+bcNDVBKIgi8Kz+tM75/R6HKDjIYB8diQ8w
         o20+RfDcfJ2r6KqlN3rUybG8JnZzeNiwI1ACYwV+UqPN/jCGt8hqzqsaZox57oJflahO
         GFtkU3GdCn/E1gY9lwzj29/jh+M7qr0e7i3RPCKVkr03tMgNkkwxfKahTtQngypNqtKH
         x3mw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797689452; x=1798294252; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nlUHHmxnu2jBo1Ele3zGWKWBLJzkRuYRK5BB1Rbl13g=;
        b=a8nvOKpKlPtm96qaQQH0yNuVmOlBAkCC0W/lE3QvFdj1uPHpLDLKo6b/T8wkkylQ5b
         eALW/Eg1CzhUnh0RFEzPxoFOa06xvE9ICwtqmh04Ul2hqO9X1hCfRlo2n/pXZt3PQkxm
         Sp6fZp3jMiREcN0CofdPCe6nSkiiVANyq38d2IEbSS4VJoNSO19uwWB+zzA8Yd4TTOIo
         gROPcE1m/x1HidxogBDW5IrcKYNKVzMBQiOzbSneNZMSMYPobrFO9Rg9BFe+qYraOsHj
         8wGqdU853cZt22dSgQak5s2QLJ+J0dfvyYMumNb8uGQMt2sISMQuCe6nQfut1PPGZOTM
         RnqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797689452; x=1798294252;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nlUHHmxnu2jBo1Ele3zGWKWBLJzkRuYRK5BB1Rbl13g=;
        b=UElw6h33PUOYsVSUAR7WjGM1GobKTamSIzjjAc8in2o4C+zHvsX2GqeIAKjeKUP2+9
         aS5H0g5B5JhvhqL0BIMRAgEt8kR9KbX28uenN0j+NeHzVB0AzgL9VNcNwhp+vhaHJv36
         u6UpHre3GFEh0TuSLeOHTmI/sVabJ7FaYotJdd7u0xq/xGG4OlBKYtmr9yX60tuzhMXF
         tGHdj2geyCGdiKsOuZfLZANZrfTMVqIfXiegP/qQ1sx4KW5k/LIzjU7lbK2E/K3zVVLo
         eQhkfDVSy0SOpstiJLVn1/5NH/svVq4weFtRegddhjRo8ZWm/9BMtyWG9vqkO8j3qE5Q
         8tSA==
X-Gm-Message-State: AB4q+uER3duf/V9eHtS/ctLTwX/3DqXD56n4gUTpRFcYPEoRF8xNG08+
	4rd7756+fL45xgnIEhsL9Rq3p1yQnk+D1vqmUODJBUf/rL0EX7KQBe7lecdzFOF5aG6DZqd11Af
	2ofqNwTho/XX8f4imVj3sSH2XcmZM6qk=
X-Gm-Gg: AZFdTZcVONy5IVefac8TutLqRuZRcvtvh0SPuybgNbD55eSrXdyi8ttMyaMjCdbonSd
	BBEzk2R5HgVo5tkfi9DNXfpfkpfgcXW71xOZ6fkrJyEG9/7TQI4dVd8BQlgH945QUHSXEMo1jVX
	0bgGufJGaTGMU1YK7zRMTFy8qbi6ZWS6SoJ12TT4Z6ZUwGnblwkjJEUKbT8qjOhVXpcJvJhkvAa
	d7WOlJbitUT9mi2WV86BJR43vLhhccUkF86SpRwX9q2fExgSbc+AbrWHZFqq6fyL//ch50ABk6K
	pdPJX1LELX3u9Avva0/pheL4lSfcI4toD4I/nmma8t3+tp2e2lDAOT/Zk2XD005pAESXh/qwTXy
	JGCpWB8F9zVjgwqG5YHbZBEfwW1QS7r5Jv8QQJ93XeSs2aIjrz0v3Hwfio/c+JkdGVe0UqjfHeo
	vrxPCsc2BSqpQTzqzDza2r1O2rcx7BFdBtni8V4Fnc6zi70aXHNU6Nw5oPW11cksjQu0QPP2ek
X-Received: by 2002:a05:6512:3d28:b0:5c5:4c6b:fce3 with SMTP id
 2adb3069b0e04-5c580a85d04mr316177e87.10.1797689451474; Sat, 19 Dec 2026
 06:10:51 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127-timecard-core-v7-0-ahmadexp@gmail.com> <20261218072252.76acba0d@kernel.org>
In-Reply-To: <20261218072252.76acba0d@kernel.org>
From: Ahmad Byagowi <ahmadexp@gmail.com>
Date: Sat, 19 Dec 2026 06:10:40 -0800
X-Gm-Features: Aa3M54qApTtsrRmlJLPeQtGksYnQf3UDz4slYiPWM0JjD7i9n4G-8HOExoAmxZ8
Message-ID: <CAOQiBWM=-vfPgjsukGAawhRJ=KV+8XxEL_EGzJbUeZNVbtYE1A@mail.gmail.com>
Subject: Re: [PATCH net v7 0/2] ptp: serialize requests and stop active EXTTS
To: Jakub Kicinski <kuba@kernel.org>
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net, 
	edumazet@kernel.org, pabeni@redhat.com, richardcochran@gmail.com, 
	rmk+kernel@armlinux.org.uk, vadim.fedorenko@linux.dev, 
	vladimir.oltean@nxp.com
Content-Type: text/plain; charset="UTF-8"

Thanks, Jakub. I reposted both PTP core v7 patches unchanged in a new
thread. Patchwork has the cover and both patches:

https://patchwork.kernel.org/series/1248741/

Both patches still apply to net.
Time Card driver series remains separate.


On Fri, 18 Dec 2026 07:22:52 -0800, Jakub Kicinski <kuba@kernel.org> wrote:
> On Fri, 27 Nov 2026 11:20:35 -0800 Ahmad Byagowi wrote:
> > This series is limited to the PTP/PHC core. No driver change is needed
> > to apply it.
>
> Looks like patchwork archived this series because it wasn't processed
> in time. Could you please repost? some of the maintainers were on a
> vacation so the patch review queue grew to crazy length :(
