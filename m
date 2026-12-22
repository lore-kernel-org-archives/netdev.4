Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797974469;
	b=chQ8mKWVUL/Zsh4MQCjLJqhN79afpA1lIfdNClRMvtw+/o0BVShWeZwf6ALquW1AVcGE
	 UqVnlqzvyZEDa+BthFb8xd0y4Uv05ePnoJkic+dC4QKZbtI2gH3mhcOjw299mvhWlUB8Y
	 vMyFtEi5Ve99RIKVCXR4oboUgt+k+1qUwZTLZazdM17bDYe4bTiL/pNrhmfPkZi/bXsdY
	 D1RFLFKZF3fBLHdxkyLsK7DOceL9NL3+3omVfr6pyw5/tu/PZ5sdVkS5V4kALYb/LLAho
	 mXhi8v4RVlwObEqY7J7C+lBEV+NcosZk2sp5Wbl7jvG42BQBMZxvrF8pMM9OZIGIG3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797974469;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Subject:From:
	 To:Cc:X-Mailer:References:In-Reply-To;
	bh=b8cFlflYB47kgC5wlfCaQyWuCAqvObLEptsEDwk1tFU=;
	b=Tw/GbeCcks0LyfDNw3vr6s5956+D0gv0Vg4xbSRPcTJ84zvkXroM2X/Zyrhr42qHNczC
	 QnSz/eP4dazmwpLsaxS94q7Qodb8IyN3PVdKQFjjqvM+l36EvZti6uiSTrHLTL5tF28jY
	 NPmORNhIydCaeHVppXV3ysTmXz7diD3mzkAli9xgDAv60uQts96JMoXrw8cQXfCbqx5jy
	 MfgDdjQ7PYIudKnjaEXUwm4gpKUPWYd5azxVNtQuV+mFu1j+t7gd5fTpQhTBl5SHWo3SC
	 rDvt6C+Pw/O2FiJBCGnrY7LimO4LgfhPuNyyQX0kakmW6Pihxg7fmPR7oEzcxtAzdUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CX6vZXA2;
	arc=none smtp.remote-ip=209.85.219.44
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3857C606A334
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 21:21:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3857C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CX6vZXA2
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-91c847584b8so11765316d6.0
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 13:21:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797974467; x=1798579267; darn=vger.kernel.org;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=b8cFlflYB47kgC5wlfCaQyWuCAqvObLEptsEDwk1tFU=;
        b=CX6vZXA2tA+gRp0ePFul+XUMTmZJ/dZ+yroXyxuDZELXYUmzl9S4j7O0EDX9Fi1jab
         +wNxu3NEyh+/KAar6fuxmTJV/g+k5b35ugGfbDpAjW7SSxqDHk44xvYCs5IttgZ77Mk7
         FIth60JTGDribc9UYr42+FmmDNS9o0N2aYblXkqa39M2K9Kv18zlHogz08/smNF2mW0D
         8jZ8bwv12B1aHUVNyS7qw2Gq2RK1Q1CSfg6cMzPQJgJzPd1Rxnwnr0U7BaMlT035shOI
         Y78fnemyLyF6UXBa3UCg5QictJ35NalO7XuJklialIg7e3MROeFWG/Y24A/4t0tVa9bp
         B5xA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797974467; x=1798579267;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b8cFlflYB47kgC5wlfCaQyWuCAqvObLEptsEDwk1tFU=;
        b=YnzMrzOhtn5TC19wK5rQx0eZZhhaoJ4MZAn9cZba6mxvIc8eoWm6hEume80gCnPvvS
         jUZdpcD6hlT+f2yO7yOBTgrS09lW/Vfr/PwIKesvDWcfnqYigN/lC70ca/Ewpkwadsv+
         GiTkibnznWSFOSjNWGq8DFCNRY02lJeYjE5lUV7ThGvm3eaQTjSv3AfkuaRK5ZHMSISw
         lNVKvr39BqJOcMe9LQ3xaTIl6dKQcITIWI6X/f5BBEwBegzcMM/4ensh9CdoZ4v3Iq/9
         I2GlNzi8KytIg205eT0QrsUVVXCt4+608hfVuLXbQ+ySbOaTGDLp2R49PbQFnrUFdTgw
         YTEg==
X-Gm-Message-State: AB4q+uHNGDjwEMf4H6EKSrNAt2xFXjHzt5NMoYG11P1xpPwIGyHiJfaz
	LzKx5xuuUMdQRGC8DBCq48tixH/wgTM2qTHa0iIgfmeptY0GY4kicnuW
X-Gm-Gg: AZFdTZe6uUC88byrawisIWFh0p8DFyVux/fC5r0+4Cz3VQa3nOzToMV+512H9iLuX5k
	wZ73nMrH0cYEuMTL6Hw4qLHiDCthr4N4cC+KGFjxpsuwIPCg3BeRHorkE09LeIP0OsvvimDdLFY
	MhWyOqOanegwlfAL0y7FgUMWmajtyZKFWJ/buM5j2Op20QYPFr3zs1rABagFx4z7RjuLC4HRyOh
	QtTvMSCcZM0DWf6D+Os++yZ4UGSC+WrUq80g5jjYWYwwwLgTFsP5tnbS2vJ/X/JmHtZ4yF40cC9
	N4SBvEoOZDzFiioxCmSkwhcTBSZP4yZ3m+JcMleTZgLizGzBlxtzToUSIzEF7RCp8FBXRA/bpkL
	iPlTenalxAjTyHetqxMXuCzQUadiGN5HOdbbTDezWORqPjXTu/cxuFENpCFujvKotplLYoMQk3j
	aENS3v4cpVXk4dgG6JKjVn6eiNyOyjl3yJ8KIkSgvU6qVy8mLWQtgTdMs9MOH1GRz5Iw5JXVFqL
	wzV5bol/YZwFFsfsHkzb+Bod1WneLJORFw+XTNRJKuuiOPryA3NVhfNBh96h4dFlJgAfW23M/Wn
	1/2HHyYSA/d9y7V7FmpOT+F+LBFaRcuI+DE2
X-Received: by 2002:a05:6214:509b:b0:924:96fc:b148 with SMTP id 6a1803df08f44-9249d048c6dmr80774836d6.29.1797974467091;
        Tue, 22 Dec 2026 13:21:07 -0800 (PST)
Received: from localhost ([2620:10d:c091:500::5:ae6])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92478e771dbsm85426626d6.14.2026.12.22.13.21.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 13:21:06 -0800 (PST)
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
Date: Tue, 22 Dec 2026 16:21:05 -0500
Message-Id: <DNRKR6RLQVSH.KNPWAUBROKCG@gmail.com>
Subject: Re: [PATCH iwl-next v2 11/14] idpf: psp: add support for psp tx key
 deletion
From: "Daniel Zahka" <daniel.zahka@gmail.com>
To: "Stan Iliev" <stani@google.com>, "Tony Nguyen"
 <anthony.l.nguyen@intel.com>, "Przemek Kitszel"
 <przemyslaw.kitszel@intel.com>, "David S. Miller" <davem@davemloft.net>,
 "Eric Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>,
 "Paolo Abeni" <pabeni@redhat.com>, "Andrew Lunn" <andrew+netdev@lunn.ch>,
 <intel-wired-lan@lists.osuosl.org>
Cc: <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "David
 Decotigny" <decot@google.com>, "Madhu Chittim" <madhu.chittim@intel.com>,
 "Emil Tantilov" <emil.s.tantilov@intel.com>, "Sridhar Samudrala"
 <sridhar.samudrala@intel.com>, "Brian Vazquez" <brianvv@google.com>, "Li
 Li" <boolli@google.com>, "Alexander Lobakin"
 <aleksander.lobakin@intel.com>, "Daniel Zahka" <daniel.zahka@gmail.com>,
 "Willem de Bruijn" <willemdebruijn.kernel@gmail.com>, "Kees Cook"
 <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>,
 <linux-hardening@vger.kernel.org>
X-Mailer: aerc 0.21.0-threadmapfix
References: <20261216102331.1525250-1-stani@google.com>
 <20261216102331.1525250-12-stani@google.com>
In-Reply-To: <20261216102331.1525250-12-stani@google.com>

On Wed Dec 16, 2026 at 5:23 AM EST, Stan Iliev wrote:
> Add support for deleting TX keys from the SADB:
> - Introduce VIRTCHNL2_OP_PSP_DELETE_KEYS (562) and
>   struct virtchnl2_psp_delete_keys_request/_response.
> - Add the delete queue, filled by idpf_psp_queue_delete(): a list of
>   the TX keys whose SA index (hw_idx) must be deleted, which holds a
>   reference on them. No deletion is queued during a reset or remove,
>   as the SADB is flushed then.
> - Implement idpf_send_delete_psp_keys(), which deletes up to
>   IDPF_PSP_DELETE_KEYS_MAX (1018) SA indexes per request:
>   - the SA indexes of a request the CP failed, e.g. because of an
>     invalid SA index, are retried once each on their own;
>   - only the num_sa_indexes_deleted SA indexes of the reply are
>     removed, the others are counted as lost;
>   - a request that timed out is not sent again, as the CP may have
>     processed it: its SA indexes are counted as lost. A late reply,
>     passed by libie to idpf_recv_event_msg(), moves the deleted ones
>     to removed, at most the SA indexes counted as lost. A late reply
>     received while a request is in flight may be the reply of that
>     request once it timed out: the SA indexes beyond the ones counted
>     as lost are held back, and counted once the request settled if it
>     timed out. The counters are reset under del_lock, as the mailbox
>     task runs during the core init;
>   - a request that couldn't be sent is queued again.
>
> Signed-off-by: Stan Iliev <stani@google.com>

Acked-by: Daniel Zahka <daniel.zahka@gmail.com>

> ---
>  drivers/net/ethernet/intel/idpf/idpf_psp.c    |  44 ++++
>  drivers/net/ethernet/intel/idpf/idpf_psp.h    |   3 +
>  .../net/ethernet/intel/idpf/idpf_psp_def.h    |  30 +++
>  .../ethernet/intel/idpf/idpf_psp_virtchnl.c   | 240 +++++++++++++++++-
>  .../ethernet/intel/idpf/idpf_psp_virtchnl.h   |   1 +
>  .../intel/idpf/idpf_psp_virtchnl_def.h        |  17 ++
>  include/linux/net/intel/virtchnl2.h           |  30 +++
>  7 files changed, 364 insertions(+), 1 deletion(-)
>  create mode 100644 drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl_def=
.h
