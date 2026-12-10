Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796939532;
	b=a2yH/uvvUr9Md6770TPIDdBrT3e9itum4VBRvje+2mZDjsvc5q79b2eRKawafNr22Nwn
	 GG1OpKpqxvlyLIY8a9p3Le5pTMIxP15K/g3CsqiubZ5VRcgiRxoJ44eHtBD2dJUGLpAoz
	 ZD6O4TZuURTisq1v9LJONH9cUMgY5vzbNxoZYvlL5VwWqAVpzxWyOnN1nlS/b8CAijXgV
	 eMs4Ihel6MjlwIofQCfScCec8wGTSzammDt5vmKuPTwKMbSgOlRLP6nBNjYNBd+6/yKZz
	 S9z2wDxPu4e97s2gSd6fpwNN/SOo87VNrc5zX9fhqhnf88t0waErwT0KrkU3LgRr5Yg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796939532;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=2ZxJsIa+ag9JZ6PTfrA0BNvwS19hnqC3D8Km16uaXDc=;
	b=SK4UHXeQgXwpomSiOVGeSogqSFJ2hYFDDFhOdCYn7iSqvyJeIWZFie5SX4dCqAgPxb60
	 LHHB68FAPlgoNB+2kWTyi2xkPCT9PcZIfu7WXwWWBLOpJbNqDbotp9WwBOrk5f9HBvnVj
	 Rgk02Tcs0ht9SL3zbzlXok66zzkaONgCZUiHex37H/Cy6pbzUtcHVITqn2fywZuX5aTJ6
	 mlTDUGyTdI7dDsG1d584eLUl047WNIaNiTbGokL+s99h0FWFhzowdNIZo/9efrtq7yL3s
	 oc9ZnzgpKc+gN+BXgcAZ6iD16f6vVmQpRCvwDUjdsmjBrmZWcNbot7SZuvXuGNtOJgw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Y1aYHvuq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E679606A334
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 21:52:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E679606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Y1aYHvuq
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b869ea8224so3830a12.0
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 13:52:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796939531; cv=none;
        d=google.com; s=arc-20260327;
        b=ofhEPU+VRuAIpPUqrufMT1W3rQQw0wEKA02mlZi7HnRrENQj1FD9XxGGZrsASfRwe6
         aik5x8eaeYLTkT9a68ZEB1wR3dMijxhjKc3JskDrYqoVudfAupIeFlPp8nPQpk35K9Co
         RkrFJBgdStcDXnJtIsYPVbO1CTdyubzanrI434r6v4CjW/9VUc0DIa8iYHu5t8VoJCXo
         wYciZB9UpfQ+R+HdZou47IrmICptOxWkjFdU82SAL79zcsmffLFGDTReJz4kUAPPBXUh
         Te0XOo6gQPPuawYGc3gt9tkmzs+EZnT5+okA+PN5lNd8aMj8NtONnufoy9IuhAtGz5Y6
         1ivA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=2ZxJsIa+ag9JZ6PTfrA0BNvwS19hnqC3D8Km16uaXDc=;
        fh=aZ0TzhHIxCG49Cp4x+87uDNbQL8CAAXOO1o9OA2XcTg=;
        b=gQTGl5eg5Yw8rYeerGMnk/aZUSvO6IdP4eOMAGqjcPh+EO08Za8yslxSLI6joEMnuH
         3xuN007P6bDL7gvO6jTQ7cO62XTScgJ+l9NTHrUJfnw+bZfY+a3vU8O78vHvSNXa8fgg
         r5ePAhrS8OMncg5toP42uf4Ql/AjCJ3pWV4rVZvP71Nn/89d7rEU+LvZZ//Md/3oPFhT
         jTOjVHdUehPMnJMdNixkoVrN6ZKs/5wbHdRK8mn3Gqg65xcuXILO0GhNkqpuJpItHtXZ
         FFbSAq5P8jRq/B8swe/UQYCJBN3sixgzOR2ZzBc06VQk8VuiJ5GJlJpxR/97wlIlzUfM
         N43A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796939531; x=1797544331; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2ZxJsIa+ag9JZ6PTfrA0BNvwS19hnqC3D8Km16uaXDc=;
        b=Y1aYHvuqUR9LNZgjfoC3gwer0pBNKxs0VjWRE9mgtL2KgqG688MYdQD0/L68RIrq+x
         a/0yhpp3eqAgJp8zyuTixCNpIVNOQeaWK1Aw6nhgnACrY3xKnZef8L5aEpD56iPshm3L
         5016JZYbxKVmGer0vweHYSLSG9LPhX7yFZ0w701Nn7t40ZeE7VzPZGPSMcL12RiYcIxI
         tcjJvC4zMc3AkKdHgRznGUnRr0Li7JRv3fU7llkSoIUKn+t32t384H1LrElKyNnhvmkG
         QO0W2sj2FHs24uBKXgKJdxSRGAbvH6kjVzL1t14Fi0mbL2ZpLg+WeZVDrkNRvY06Mwbl
         qz3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796939531; x=1797544331;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2ZxJsIa+ag9JZ6PTfrA0BNvwS19hnqC3D8Km16uaXDc=;
        b=sfPQuuxIXkVD0B2x6f9d2KgGCBWw3r+riDPj3OWx1lXeJ3Xeyb15zMk/8dtj5rVLta
         GKPUmhv6O3YLL/zEslZYYzaslRUd/E+RX0i8w/6GYs5yGge7fIC9AbkvBp72Gimwqtby
         LVJ1nz0L7rNWL+rn/YQJ3fS2e3G4weoD90j2tbwiSToOEeb/PG8Yfrmg5kSD6D2uNeCG
         sOAOn4J3t6MTo3FU9IIcTmLGWDjQCsvf5tU8qF6wGQ2XG596mABSFDBgOe0qkppwFpbk
         Rq4BiLA26VLpxLRh7Vzb22E7cYukVP5cFkTuLq1sWib9E46eFGk0MKXGOMnBQ/oZxgQ2
         6Dgw==
X-Gm-Message-State: AB4q+uFh76y12fZ+7dixgc5nMyZxE4pI7qekJuJNXzM+Pnr53IHIHQPP
	YNEc+/VoCVUpnW+Sar1qdNMtVvpmc6N4gGEXGnCPSDP/0eYCXlN2djhO2XkQo98zjd8xvNQjwPP
	+nZVT19law5hdtqZz/BwjbqEJrNgdvi/UtSTyo464
X-Gm-Gg: AZFdTZc2GzWrDUAmigEbSqDLKRfgrPrPUX03rAyhxw5ADkO8jGEktn0twaB4L8A+/Ns
	Di7GvQu9kPLw2cD+QOgCaFr6q/FZF7fQNTbo4fSLo5yZgiJ58hJQwhlzIu7Sfh4BOd22fm/oWR4
	t/XGEkvFUbM2n8iuZewUxJ823nHBdipR1qN0HrZ3j4oeaP63GlqSQVt6gi0EWLyFWs8Q+6d69MF
	INaR4Ss/s430JmTQkqDs5PvgSo3xj3loZtWM1vAhiWZJeD4zpQ3DgrM3ZoZ/UWlxko+N3Yd3Xvq
	Fu1w4OKFzEe2pgDHjrVPtMQn12Nud7Uu0UjS94aPqbPrjIyvSjI5hFurwkSlnO1egbHxxgCIpQ7
	3AmoLij91/bu1eXBI6N5aFTOgz2DLsZWB/NVi4Pt1av5eoA4TjhbLT9wy2f0ff697cWxF0Lhm6f
	QmQew3wYkp7zMJ1qg/kDzHnHRKY+3pmTl9AeyH08DkvBQnBTx12+S0ofbeC3FqUpKmIVmjaUAPV
	9hobdKWm8RN67v1LaA=
X-Received: by 2002:a05:6402:a582:20b0:6bc:c231:f8e3 with SMTP id
 4fb4d7f45d1cf-6c17baaf71bmr11903a12.24.1796939530202; Thu, 10 Dec 2026
 13:52:10 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208-iou-zcrx-area-v2-v2-1-09bc714cdd00@fastmail.com>
In-Reply-To: <20261208-iou-zcrx-area-v2-v2-1-09bc714cdd00@fastmail.com>
From: Mina Almasry <almasrymina@google.com>
Date: Thu, 10 Dec 2026 13:51:58 -0800
X-Gm-Features: Aa3M54qQrlZPDHI_QJYXxp2nJ1RfDn6jhLoSFmHfKDgF98u0XA306HDDViDnfdI
Message-ID: <CAHS8izM2ogt7fSJL9Sqaea+=yCt7qSqWq6LRBhRBFBTZG7mJqA@mail.gmail.com>
Subject: Re: [PATCH net-next v2] selftests: net: make iou-zcrx area size configurable
To: Juanlu Herrero <juanlu@fastmail.com>
Cc: netdev@vger.kernel.org, Jakub Kicinski <kuba@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Pavel Begunkov <asml.silence@gmail.com>
Content-Type: text/plain; charset="UTF-8"

On Tue, 08 Dec 2026 10:08:59 -0800, Juanlu Herrero wrote:
> diff --git a/tools/testing/selftests/drivers/net/hw/iou-zcrx.c b/tools/testing/selftests/drivers/net/hw/iou-zcrx.c
> index 91b025a8771e1..06a9bf8581ad6 100644
> --- a/tools/testing/selftests/drivers/net/hw/iou-zcrx.c
> +++ b/tools/testing/selftests/drivers/net/hw/iou-zcrx.c
> @@ -59,7 +60,7 @@ struct t_io_uring_zcrx_ifq_reg {
>  };
>
>  static long page_size;
> -#define AREA_SIZE (8192 * page_size)
> +#define AREA_SIZE (cfg_area_pages * page_size)

Doesn't this break setup_zcrx() for non-power-of-two -a values?

Capping rq_entries (e.g. at 32768) and rounding it up to a power of two in
setup_zcrx() before calling get_refill_ring_size() should avoid both the
-EINVAL on non-power-of-two counts and the oversized refill ring allocation for
large areas (and avoids 32-bit overflow when rounding up).
