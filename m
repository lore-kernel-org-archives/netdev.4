Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797818488;
	b=Y4+/4Voix6t100ObTsTLdzHJV4dYMlP4qC3n2RTFKYR3Fw3pDyHE+WWYGw3JbB/Bu42Z
	 Xi2WRc18rbOsfOav7TEzqPKSWkf+cK3vMxPVSEocWFkdSFJq/J3CaZfEteZoJjSmqwYP3
	 964sWBiyZFyjfhihF4bXPSaH6xUqlClgL+cLUATrN6Nm3q155bEEwHx593u0CB+eedloa
	 Zrhbowon/acOEy6Aq9NZW8En3naRORb4i0oSJTlXNzStBxNHCkbtTf4cmYctBGeeZBVy1
	 NvN2m5zIgKH80ZpgLwTLWOqfYzrttsea7YfJODoM9+jM2VBUhqbhtUJNNyD1n69nZtw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797818488;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:In-Reply-To:
	 References:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=hcEMiLj6tKezaP/6fzNRSaSvZDVem4IEb/mBxmyfjB0=;
	b=NXhwyh9GSlrzUgPpFxN4zU2EsfuOsL8dJzCnDOWFbLRJDJhEOPLwtRpOH6BzIK161S1Y
	 OWNfQOxboUetsFlEstbEOh8Jmke1JBAE1Ap7K5g7n8Dr3q857dAkZ7UK9xwFtDkbowxdJ
	 CNRz0XkTsH2rW1drqEii+9wb1Hksv/xrm5S5DONzKWKKBLd2VsNaZHKgQlwxCzq59qf+1
	 qmnYHC3IGxtYH/nPSwq3q/cn4hFKkVbgt0GUTCZSZVAwPMCDh+/QZewQg2tWY4fetjHaE
	 q8qvc/LreY3ZEPAWoP75+WwcABfHAwRt5pvdiGxJhdbMdqP5akKmAG81iqaoCBzxOzA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FvyFCJZ3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5A77606A31A
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 02:01:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5A77606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FvyFCJZ3
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so3524005c88.1
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 18:01:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797818487; cv=none;
        d=google.com; s=arc-20260327;
        b=qUYg8FYKltcF5ApY2eCHGqucHBjMwiEI8cuE3NPjfUPIjMlXG5Ptum0hyE7rRLCrIy
         qPPud/AIWfdQwYodlk9pB4+pInD3rIpEH6sopTR9gcZrj4wQbPLDcVCH5sHAvSZnZ886
         JuBlT9d1sC2A7XHBMYyJlpfx6mitwzjDgvPNZRgFCBaCQ5ZxKofe0AkakAfHgPpreZpQ
         9L64ohEabX17xYPNtAwICn8THP0wYcQFGttAauIa9JzNJkb3/WjXieq691LUYefxQ9AU
         h5g6Uj1VY9hK8I4g7hXBqSJSM3sNilDM44JnibwAOeWdgToNfi/lRf6YUE+knJoM61tB
         OB0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=hcEMiLj6tKezaP/6fzNRSaSvZDVem4IEb/mBxmyfjB0=;
        fh=djS1gFDuGon9/+MpMoEsAUSINA6rZCVCQuIXLk+kXtw=;
        b=o4NWZqj+1fBUvGf5C3s8WTvKt+3JYYsmlYFdgR137WUNndMQAVXOlFl9XdLr+XeZ0f
         vYFdVUX74C51CjSjzLkszdnuEQ2MAJA44/Z2HMh9nDH6mF4KXwv4es1Ut0QEofqmzp9A
         eREme6iweZHKKgTKZLB7Eu72voRK5W+aqSUgIxR5CyCd2LQRsrwXt1Hd9cLCw0UdAAL4
         k01Yj+2Yvf0IvibdSVPms38wJtjt8yo8YZauHE/R0fVd5sMHnz+R6fa6PLUwW8D4t++c
         LaB13y7c70Vys+sLuDm3x8i76IKBcTI6ySlo4K+IW1pjPq65Xz5Oszvoeoah/25vf6io
         DEEw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797818487; x=1798423287; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hcEMiLj6tKezaP/6fzNRSaSvZDVem4IEb/mBxmyfjB0=;
        b=FvyFCJZ3dyqovsA5Kw2Pq9igTkjDX0zMadlWw2HcllF/LhjnHsAgL+8yaI9tNz0lfc
         d0QmVXms/yEUdbUhMo08BIwu3dx4xC9OKhODmfKTpzUvaqo1ODqn5CcjHhJ8jWcU5QvK
         m+7vc8BuqU0WL9BGYYHt1kI9BfAGtyvdBk1NrjXq1h/QKIh6KhSnImgYO25ubQ5Df0/B
         ak9khlGLHzGtAUYw89cY8k4lrn9CVadLsrfYybXKpjN7yZSrpDnwm/uaUAN94QVHNdcH
         d0MUihxVS1EiRELrUglgnAMIK2NiBr1hUzro/po0b/KWlVh6Nt7gOCC4fCJQ7t13GEc/
         P4vQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797818487; x=1798423287;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hcEMiLj6tKezaP/6fzNRSaSvZDVem4IEb/mBxmyfjB0=;
        b=v+EQYWOyYPPRA+IaClckVxVUvJka9XiYXODA2PgsZfU0WOqtwUOTRIiCzLEHIdX5Rr
         shShJiAdZcTr/yvcryQdhLRCX6xiDKztyXr8FOyQJ5GBlU7q+1ZR9qN2DIHuvZxMOlMs
         LuQQc5EjUn5uWc5aa9kxhaNU1+zgKwJt3dhtt6VYC89Ou2FstKgIvoaJpftMg+N0l2OS
         qDSPgdaJZms2hwzg1lmE0VGpndd7d8ezHOx5Xs6p+Bw83DfY/PzV7IoqYZxCIAGurCtk
         C53AmW4yQEfqTME/bEEWiOVIl/ZgcmqCnXJpR5bgA9hQqzANNZeO0dht1yydulNsuPQ7
         xdpQ==
X-Gm-Message-State: AB4q+uHbAkhoLgnnCVdI8E6XgHT1w4xlZOnd6n0jtzl3+GTINcNXX4pW
	7Ky5TCjbMByJ95WHaX63zF9jhzBoorZuyaj7BsKUxgoBAoTQvgooeY6AiuLMuO5tMspIzlvHmwk
	DZ5D5JAAj+MUAJsdQEs+EYKdVFWZodS1RS+plVw0=
X-Gm-Gg: AZFdTZeK+8qb1K2bz4Babsp0Rb7P2W7Sqkg/Qid7yiKRFZLebBt25lsQ/zSBx35ZbN5
	tZhA74IMMCaoyQbndHkZQ0s2SnTe8VAvKuyX8w2+3XAseF9Fl6UdXrBti9IQdEpuy61bD5iqWxY
	AxM5EgBXRznSaa0bk8RKggYLAkFZNr/toxPOYx1QEFpV7JUDXX6EesljQHrgNeeTmTGz25192KJ
	NrmBcaUn/krsnicuu5Ip3+sEWIR9lMoAlWhs+JAJjro0yNMYi3sDslLqsK81E2nhKQ8lAoiEZUI
	vGqUCuX8CZcfs4YiWnM7sGDEQrAgjtoUpNWblt5eczMTUa19kO2Oznv5MZ5oLjIkQYTnBgbmwVy
	GFztCblw46q1XrEH4lTwIE9KAknt9MYqqLMv+EoWajSBRN2fCFDh5Dvpy3TWIH8XZ+wYzNvEHyD
	HCAEdt
X-Received: by 2002:a05:7023:a5b:20b0:1b6:19dc:e6fd with SMTP id
 a92af1059eb24-1c1c2a746a3mr4600117c88.13.1797818486734; Sun, 20 Dec 2026
 18:01:26 -0800 (PST)
Received: from 407408718192 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 20 Dec 2026 18:01:25 -0800
From: Hanyang Zhou <justiceupholdyqm@gmail.com>
In-Reply-To: <1c3a3669-e791-4ba0-a084-1a604152b183@lunn.ch>
References: <CA+TLk-4gFjSZEWAb9qhrpc9G=eio+-io-CD+PCgdzU3AHe=k3Q@mail.gmail.com>
 <1c3a3669-e791-4ba0-a084-1a604152b183@lunn.ch>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 18:01:25 -0800
X-Gm-Features: Aa3M54o6_gasYha887SR7E_nYSRwbnNDMjjr3Ad_QB1NfgZBxBVutFpoy_4L3YQ
Message-ID: <CA+TLk-4nchyYgsPRVL7=uT_0vfgcEQL8nkoL-vysLzKogeYO0w@mail.gmail.com>
Subject: Re: [PATCH net-next v3] net: dsa: mv88e6xxx: size ATU snapshot buffer
 and region by num_macs
To: Andrew Lunn <andrew@lunn.ch>
Cc: netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Andrew,

Thanks, understood. I'll send the series to myself first and verify
that it applies with git am before resending as v4.

Hanyang
