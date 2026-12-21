Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797821169;
	b=i86NZPl87JTq0vv+nqaur8Hr/STJSCxQ3P5jHziarlZNrhGXY1bTqFzoW/UE47CcxBiw
	 dWoPli8DSQPEtniOfl9nm8STU7j1IzU4v5w5Nhdw1wHK0QrqFRUIOONbKW/DF6PbTQGrf
	 w6+LlR6113MWaOymsYuN/sq5r4+wE0sJDmvUDvXyGQ7xljteWc8iudLG/RN2ZX0ROAkrB
	 y8uoavcLZmUbqI/gFO76KGQhc3Erp0Sn0VJPOmNxJdvG0cl5iYfM2tciTDBklKsx8AP27
	 7Dtyv+CIAtSHTeXoLXEuHDJOaIpiWI57nrII3sKvjKaqHPZeyssOENcn9dpDogRBfMw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797821169;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type;
	bh=S2upubEqCbja/3U86WOl8zz0rvOJ1npqVd/66leBsEw=;
	b=FZH5aVu9GIASDYr5z1yFr2O9cztu/5yLqL3i5EOUAe52XJph8PBJuUCvhITQHfIfnvo/
	 NLn8hAc3EvDzVixshd5TxM12e6fnzK1jmDJC+bQcMfM54dsm+sLGNOM99MSNTV1GANay+
	 duk3f4/MqfCFbhjTZU/waijT7XYYZ407KQ2Xb6Jjr8PTnlwX2BhYG4g5GGm4Iii5Lf6Ej
	 qTdt/OwnmBHXdwSRF7lW+7YQTF7cYzCQMZRpQV88P6G5QcpiF9ZCuILTMq+B+CFxzlj6+
	 Y1Vvg7ZZYf9/p77CIOLHZzqZswviJPF0c2HgCI+yMfkK0r4Vq9AkJRZFXNDTKo7oPhA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CyZlSmtO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.170
Received: from mail-lj1-f170.google.com (mail-lj1-f170.google.com [209.85.208.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92610606A332
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 02:46:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92610606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CyZlSmtO
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3b008db1662so27799731fa.1
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 18:46:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797821167; cv=none;
        d=google.com; s=arc-20260327;
        b=o+eWrCls4GJapjYjSxho7YAL06UGFck+2obQoOb1cfHqDhfV7+04rd0Y3d2v3SHxiO
         rGe8aIb0A3r7fWnDZ8CQ4kPoAn24zcwSc3Pg4MdMfXU2kuJL+B2PM8CsDaQu1Pd3Obcm
         +wa/5HtThrctwHl8++tufPsdAzAgdkc+gvOjQ4LeMGjOZfXSuspO+vqJFEj6O++GIR8i
         ZuBfiwIStjG7Odlxl9N09c6e4HJnHqid78GHyMSP6T++BCElaNbmCT3P1w/JE+Y4PItd
         2WYyDAGUlfS427CVSZgs1J6l2HOwoeyDVEv3TFeOVn4V2DfegD7rRLfBiYbzX/qhj1d2
         v96Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:references:in-reply-to
         :dkim-signature;
        bh=S2upubEqCbja/3U86WOl8zz0rvOJ1npqVd/66leBsEw=;
        fh=WZirhqh65yaE2kREmTdFTTqo22sH/28fbWJi+u6JKYU=;
        b=KVeuDt7Pme2jMBY5f6UTox6nUJf6fuA33muHzjl/6pr70sJWIC2wvMYZBKSuaJydEz
         9IhX1I7/7wxMPTvSfgCu/RMOFzDZveH4O/KeOPC8iOOeMK51B/CACu597+cqqxqUwPdW
         kr0EtL7HIkb9qCk0hOrKj+tQPASS/W4eQ2xPXosrwRJraJ0hdJSvRatXYo1wn2U3v5l9
         QibFw1P4YiOnyxaWJ6uRpACNFYn7MhYr2USqRnjw6grkB968Wj2anC+djqfIrPCvRtfF
         RHPsixMk+sqQs1MTAkF5UEHgrVWFTUXuGBr4tOYlmW+szMEu12rdMi60UOsPLZ7csace
         Osvg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797821167; x=1798425967; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S2upubEqCbja/3U86WOl8zz0rvOJ1npqVd/66leBsEw=;
        b=CyZlSmtOR+SB0i9XjCFWBqyRHY5z2Q38WHyELrIUBJZIzak3k6E/jCs+pMkVM9RPOz
         dE77PJukJG4XF0JeimBmog49P9Dmbx1sjMWQazBeUrsjxw0JfPyRYIat2tM92ERyJHeb
         I/wFg+Uvd6AWLTzG8NfSTPQ5og9D6zUcogD7HOoXC9Jdex5jEMDeia3i57U7xhJko+uN
         c+ySq6XN+QIcXGexVsjjAna8lQuJvItiEJWcsMDp3YffOw7jRKt+ZwfRrL+04e7ETgR0
         ryCGs6RMnXMl1MPo2g6bi3bvI96pdYAm0dIPT1yTZ2FEyRhzW60bjvEMxT8KbLd8PqkV
         F3Hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797821167; x=1798425967;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=S2upubEqCbja/3U86WOl8zz0rvOJ1npqVd/66leBsEw=;
        b=zKlVmFN5NwmYYagzCxkMljMO+eDWsmUR9ljyDf5MJylIYQ3dkaSRJY/TfX3mZbxe7Q
         pw0v+MlvqiTbEukvw70kjk272FNbcrYvh+MpvP3Uz0M8+g5U/NKpCsyngpdR4JZUn2kw
         QXz55LCyBYbRvyMXqXgh/IUW1JhNPzkH5CdbbjKmztq5k15Zuz5YIMKqcEA6Dj/XA0mW
         Pam6REbOiY6TDpj3YdUls1gY2EyyCQh96TUqqYe5HM39Pugl+rztm2kGRaQzFZccNIcu
         LiIZhmYG7WMtUxRJU4/GjnVd9Njk22pXTqz2Esxlm+s2XJ538lvT+LRJr5H/g3zBSy+B
         umFw==
X-Forwarded-Encrypted: i=1; AL+hErEPJZS6x04ob9dH3+oIa5wHOVS6wHcnV4aldMeJ0Hew3qdMXX6A2aATB469P53SlwbuZmy3kos=@vger.kernel.org
X-Gm-Message-State: AB4q+uFuMXLzfWEG6w6ZyNScIbWnPH43V2sDzRvIUQULFtYLhCErjQPH
	BcCBW/2F78xk3duYgQW3Ox5dvP+RX/LWUpVZJEj2CdCckTwLZ2OWOOewG1cbvm4opDYouG46A+e
	Jiu9q4SbqJI/mztvsHlr5Fpe8nTNWiOQ=
X-Gm-Gg: AZFdTZc2rq5rK0/mNBdGvlCuYoJGvrkmeMgPoCX8Z56+/hyHCCrL8k5B8Ch4H9024aN
	xf9v1/Lmr16LmhBsoZyH1cJZ5ki82cWl9lMP3dOak/nyqVBqekbiXeXPFF2SbLISgf+1TfHFDnH
	XzVmaxUyVv4ABy/ip7m7yPOjppqdL0U6z+YFjONJJR84YfHAaIuYW4JM0/+1oeVwmnJcu29vsrM
	MbSqf+4w6Xf6W7bTQXtLrWk9FGw822jbou6r3bhZJ0iF2Eb8lgjFqoROS9B+RUX7j3tXWfpStFi
	DBqBxv8dglkaQJpqK66eGR2gFFUFjPJdq7iVnZrsBcd7Hm2eauqNEV/O9jkxCwEv9MIcOjbzV+m
	gjiyQxxgRTYvcQnRBw59sYsMaqpUIDWw5uSEW9uMTzna2vObMyj6ZYj8M6A==
X-Received: by 2002:a05:651c:b27:b0:3ba:b042:f66c with SMTP id
 38308e7fff4ca-3be730edbddmr9830611fa.15.1797821166437; Sun, 20 Dec 2026
 18:46:06 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 20 Dec 2026 18:46:05 -0800
In-Reply-To: <ayiG4nNKIp_tp8yn@gondor.apana.org.au>
References: <20261218023826.81764-1-fanjingbo1@gmail.com> <ayiG4nNKIp_tp8yn@gondor.apana.org.au>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Jingbo Fan <fanjingbo1@gmail.com>
Date: Sun, 20 Dec 2026 18:46:05 -0800
X-Gm-Features: Aa3M54oBzcTHZKAr1Yo6ukz03QcC-QZLRtIJra0YnOQxhbNbNHoJ-z1umfJ2Gwc
Message-ID: <CAEfkMD8+LbP1G7zepv2CD-dbmRYNkyEBFXJb1q8CAC3J9W61Fw@mail.gmail.com>
Subject: Re: [PATCH] rhashtable: Serialize table publication with walker registration
To: Herbert Xu <herbert@gondor.apana.org.au>, Jingbo Fan <fanjingbo1@gmail.com>, 
	Thomas Graf <tgraf@suug.ch>, Andrew Morton <akpm@linux-foundation.org>, 
	Pablo Neira Ayuso <pablo@netfilter.org>, linux-crypto@vger.kernel.org, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, Dec 21, 2026 at 09:54:42AM +0800, Herbert Xu wrote:
> Please explain exactly why this is a problem instead of blindly
> repeating what KCSAN says.

If we pick the old table, the rehasher has to take ht->lock to
invalidate walkers and queue the RCU callback.

But rhashtable_rehash_table() can publish new_tbl while the walker
holds ht->lock, so there's no lock handoff from the publisher.

On SMP Alpha, even if we load ht->tbl just once and get new_tbl,
list_add() can read a value of new_tbl->walkers.next that predates
INIT_LIST_HEAD().  It uses that pointer to update next->prev.
The mb() in spin_lock() precedes both loads.
rcu_dereference_protected() omits READ_ONCE(), which would put
an mb() between them.

On x86-64 I saw the KCSAN report but no list corruption.

For v2 I'd keep the locking as is and use
rcu_dereference_check(ht->tbl, lockdep_is_held(&ht->lock)) in
rhashtable_walk_enter().  This also covers both updates to ht->tbl
in net-next's rhashtable_flush_and_free().

Thanks,
Jingbo
