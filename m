Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796764743;
	b=Dx6OzoOAl6xcrOAOPN3dVcFuuigKEV69/QdLDSvMRVssfylrQ6M1FLTHkz2aCgOWesQ4
	 h4oYH/frDFq0x6gnUSku4lKhsQmkGBU+RiHriK4I6tIaEtI/kSVi5tOemo+gi5FFeh+dU
	 kKIrbh2Pk9sUghNEsjoJhTYI0IObNEEcwYbNqXkuApyZfOfolY1A2ZHMuzG0jDnEWrd14
	 os4F65Sys2yFQf6YCmpV2bpUP+Y9i9W18SBj3ooHtb7LWB+NqVPpu05HtJwbQ0q3LFUfV
	 kF7D8kNsTGm1rn1t201RbSqrUdWTn612pM+HoiGrSyzsEwAoj0EusNaX7Epdf2Eyiyw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796764743;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=VP9UE1RI7sxKkyXBQJjmYQDRL/0ma8UTrAF9dEZf6tI=;
	b=SRgRfaUiZdX+JxSZZUfB0gtgxE9cGYmypXTFYzFf0MMqYWgevHZWqXFpGnG35YGY/8xr
	 Hv8ChXOkgeDswriFy2IEW180imlPl7D0VnwC+EhApmyIoji7OUfxiFiWqmskwA00OWsy7
	 9NfjUIvtTh4aLVFC3i8knhIGNwQQWoEyGK6n4TUnAJ7e70kSJOClFYdYPYGBegWt9jnnw
	 uStantmCIUeY2juVHzdDZUHfeiK4BOvUjWZcJX3z0UZLILmbWub2XGTNIwCzdvlhoh2dp
	 2u3nKWpXWbRVijS+4gM4VTF8sIz7l1FFn7RIoWOuOTNFn0uhO27/tG5Lo0Iq/wv4xaQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=USRxiFOz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34DF9606A336
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 21:19:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34DF9606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=USRxiFOz
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f0213202fdso1643895ad.3
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 13:19:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796764741; cv=none;
        d=google.com; s=arc-20260327;
        b=g3buPZ8cRG/8osyfilw/kxkLXQnUtsNfhWE5vxyUJUxI6C3FrhKVGBJCDY5WwhmTJc
         +8EMCs012UU1kcrpuKfogx6OSiW0ybTFPXO3NSQswVAJUtlM5+CLCJaLji7jeLt6TXJ9
         AmkIiNMGu3YLSqPQxcVLXrnfLHTG7f8FTEaw+/EHFub6JBEnTNdBbxMdrDIxIWd6AvOY
         GXq+j/s1w7fJS73FH/elnDlcQaCbCC19yLHGGqdh10i+IAfTp0t5yl/XtbmE3JXINJ0+
         nEeNDVaXK0pUBYqAcDnDmZMxo740WCV0OzhoQCDmR5CBnq5FUCgMZwngvWCjZGPGodBb
         LEbA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VP9UE1RI7sxKkyXBQJjmYQDRL/0ma8UTrAF9dEZf6tI=;
        fh=m9PmE8j+qzzftu2PQHJ0jb+gsNgnDx5XQUuf7zwkK5A=;
        b=Vc1PjCHoGaYnnTs3DB/DCudF4h5lYtWPnqbWGFWZLhm/ACeB9R8GnSonKmWV7PwQld
         ihj2ibYmKgBH9xL7n3fEqUooPv9TRYSIxSLXPSQ96HaZiML5ltRhI3fjiyy8E5Lt1A4L
         l5j/xsjDRp7JWpWUb+4wvdv/ZshP/7vHvbbwbzcmZhUg5mUwI7wrZsmIwPnipenw09NH
         GwSIV5Kbf1kDL5s5v4plKi2xlwB3rth5rahipcvv98Sc9sBUJW4GeFa2aB2BfhsO3F9+
         /HL2AlNRs+xeUmQTS83f3dPkII7dOxu+GREFbdYcEyx49F0qYGBk1xp1HSegcXAY8/BD
         juhg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796764741; x=1797369541; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VP9UE1RI7sxKkyXBQJjmYQDRL/0ma8UTrAF9dEZf6tI=;
        b=USRxiFOzzY0XDwIKoHjtoOcJSxVeIgjiRsUyde/yddGB+3nGCeOJLT+luEVZ3IZ+gL
         y4XsNeSm0XGqBx+aETYTzpfqOUh0vbjkZjdP5Y4O6X8Lm6uPayws2yZCMfzpqeFssCv+
         Hg7ICJ/vWuFjdB2wrBqbvQm1Yjvnb4+G45rCuUhg+oTxrFRW5sOlBtLKBohjSFFuNd+m
         IOwGmhiBSk5ZC0VJfPFK9LUT4JxEuRjM83OGeaDFLIeROB9YrcfCSs1hoGzgUC2o12Bj
         9wJZRo0pO1Nkz1JtnKzgtv4cfgFcfbeDWP/SguXi2bJ9jCfHXO0VUQb/XHGafyC3c2mI
         4Dew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796764741; x=1797369541;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VP9UE1RI7sxKkyXBQJjmYQDRL/0ma8UTrAF9dEZf6tI=;
        b=pjMkfQjnlEgQ+2fWYPr7ABkXJ9EwkwD1+V3RLMTPw+vumKYVwdLjUqYYmghgfZYbWF
         WAwUsHOsVBCANUzxxxBvWZKXG3nZZu4WFyVG9NqBxYl8mEWK7iG6u6G5zW1tDhCchh6O
         QCPz0oEjOdrgzTmeiKQs6XrGPJ2t4IyYE+pKw1Ax2PEspAck8PtdxwrKiHxYhljqYhX1
         fbJKxqvJSQkNFOJJKUyuiTPIgpvsY1gIPPwMd4LtvwrJevcbcbvn8mnf45+qkTkNWrvm
         7vrph/NaKUgWUfHKqxGnwe5vUGAtDQuPuHQ1iK2R07TrKg95DvL/Yph6l7Mr2tRI2cIf
         ccyw==
X-Gm-Message-State: AB4q+uEtIRH9XPc+Bt5U3SCkn6u3DbuDDjkLtk+o+/5QtwlKEqBMBc35
	Rh2WGmbLyFglt7bSqjmTVYx+0QOzsnfxAeFVYyM5lRpwv8r56523FhzkeLmOC83+QuH4AumOxdJ
	UOTMs2XPhyU2S5itkGCqE7jca+dWIOGqTx63nb1/E
X-Gm-Gg: AZFdTZeGEoaLVty/jF9pOnd3Vlm3wG3JilnvQRGKkQJ9XiMViEG2o7PSkOUR9sWFreX
	/1yAEQd2PdeJ/3xYZ3Ol3mlTa03j7WnG4I0PU0ayjSKZ/7xhRYR+EjGX7aCMhuXvp0err5hD52w
	UkKqHvw8Hqk8jop12I4eAU0GSv9XtH4FeRL4U8/cNdGacX8GfIJRqtUOj31WTKSZtF/bM16fBkY
	Ri5BIFEbJPJ2oa4qOCovqWS2nAyGjpCbygtZV1OIdS+OPQG8c/K10ARoOGHCRYEJY363a1PUCVb
	Jbd/JEXoYHgABFAqzciHfH/Sqje4h7XxILFZfi43GmGaRhnhvru+io8PsW/v5/OPCPXws8vI5DA
	lMzc+BcmQVkFRK/EtbbSqLcwWw8ULD2SSYiwrlBUiMZ0ghea7PKQqJN+NSC/8zPUY9tiomrRlrn
	hB7r3f9376r7Y8/g==
X-Received: by 2002:a17:902:c404:b0:2e9:6b5b:3db6 with SMTP id
 d9443c01a7336-2f42c43e17fmr5526335ad.30.1796764741382; Tue, 08 Dec 2026
 13:19:01 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127092325.3563681-1-xiaolinkui@126.com>
In-Reply-To: <20261127092325.3563681-1-xiaolinkui@126.com>
From: Paul Moore <paul@paul-moore.com>
Date: Tue, 8 Dec 2026 16:18:47 -0500
X-Gm-Features: Aa3M54oYbeq6f94Nffr3DtBUDvNKscZOEv98jEctrByOEkaOiLuz9rfVAg0qvX4
Message-ID: <CAHC9VhTfm_kvDmUf8FxJxo7qYmaBNYmjC9Vt3HHMzfD9yTWj+w@mail.gmail.com>
Subject: Re: [PATCH net] netlabel: fix a race in netlbl_unlhsh_condremove_iface()
To: Linkui Xiao <xiaolinkui@126.com>
Cc: netdev@vger.kernel.org, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Simon Horman <horms@kernel.org>, James Morris <jmorris@namei.org>, 
	linux-security-module@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Linkui Xiao <xiaolinkui@kylinos.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Nov 27, 2026 at 4:24=E2=80=AFAM Linkui Xiao <xiaolinkui@126.com> wr=
ote:
>
> From: Linkui Xiao <xiaolinkui@kylinos.cn>
>
> netlbl_unlhsh_condremove_iface() unlinks an interface entry and queues it
> for freeing without checking ->valid, so it can do both a second time for
> an entry that somebody else has already removed.
>
> netlbl_unlhsh_remove() looks the entry up under RCU, drops the lock,
> removes the address entry and only then calls condremove_iface().  If a
> NETDEV_DOWN notifier runs in between it takes netlbl_unlhsh_lock, clears
> ->valid and does list_del_rcu() plus call_rcu() on the same entry, and
> nothing serialises the notifier against a STATICREMOVE doit, which only
> holds genl_lock.  The second list_del_rcu() then dereferences the
> LIST_POISON2 that the first one left in ->prev, and the second call_rcu()
> queues an rcu_head that is already queued, so the entry is freed twice.
>
> The default entry can hit the same thing without any notifier: smackfs
> reaches netlbl_unlhsh_remove() through netlbl_cfg_unlbl_static_del() and
> is not serialised against a concurrent STATICREMOVEDEF, so two callers ca=
n
> each remove one address from the same entry and both find it empty.
>
> Check ->valid before unlinking, the way netlbl_unlhsh_netdev_handler() an=
d
> netlbl_domhsh_remove_entry() already do.  Everything that invalidates an
> entry does so under netlbl_unlhsh_lock, so the check is reliable.
>
> Fixes: 8cc44579d1bd ("NetLabel: Introduce static network labels for unlab=
eled connections")
> Signed-off-by: Linkui Xiao <xiaolinkui@kylinos.cn>
> ---
>  net/netlabel/netlabel_unlabeled.c | 2 ++
>  1 file changed, 2 insertions(+)

Looks good to me, thanks!

Acked-by: Paul Moore <paul@paul-moore.com>

--=20
paul-moore.com
