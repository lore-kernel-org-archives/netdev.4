Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797963576;
	b=ccKN2g2Tv79SrSLXcM1TTbzyciDQADTB8nvyYBDab9Qs9MAy7DDrfW6kTfMmd+e5Ixlw
	 okmWTblH3LLN/xfrRTuC61j08u7twrqfIRdD1i0KBEziv9JWUuv4Y3MOmdIZ9qwzv2Ioz
	 A3rEHEhfUl/aQRD6XV974NEegTR6HCKuNw6D+w8IYCcM3rVDj5APKrye6D3BKrMKT/9vE
	 Ieq94ZdXAki76VKnfJUE82PVR5wfANdw8jHi8eYGw2XAH3+ZQWltfGTIFS+qLspDwLHCQ
	 gOWetu4sEWHeVIpESr53VenztzSpuLq1+YGIxRs8SkXyR1BIETF4ZMB6HIanV8CxVqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797963576;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=7Gq7u/JgxjdSfu6qRXbS6HBeXXq1aUcS2tk3FxC7L08=;
	b=l1D8zt37K2K3hYKHTfUHSqXv1OdC3NtJ/V+Mhfdlxo2n6IpjbubtkQ0fcYe/GouQjq3h
	 Els0SFsDQEJEWVi6TeSvanhg3KQFdNl3wDuYFfVNIG9PRJVDPi0hgRralFPwqPgzTgS7z
	 87cArYHnnGPaguQnk5YT5oAs+w4oWQs8Ke6mvlXyZJCSifzG5FloyI4Gs3icuuO0jRTBG
	 mYmuWpTOj+1NkMIMZfwy17Rk4HarY5r2lg87swp4wKDPi5WU8SySR/S4s5PYAAfsdsxL6
	 U9fBnNpPgEmZ0jhutmouxiFC2QzRc6VSW6MlqbYp6HADH+5Z3eTnSDPIvXbJP7gPEAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=lA1vkWCn;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78B15606A337
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 18:19:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78B15606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=lA1vkWCn
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b589050416so924978c88.0
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 10:19:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797963574; x=1798568374; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7Gq7u/JgxjdSfu6qRXbS6HBeXXq1aUcS2tk3FxC7L08=;
        b=lA1vkWCnHTX7MHGNTn/XAO7Vrivfa0uWJRAHGb9vxC4OBOKpUlf6eo9P9oqd31lUzw
         oVT12ypaV5fV9lOKmwpYf9QF2bjyrh6ygG9zC6Zau8GLqsg22TeuAU+y5zVHafowQO1+
         zwOk4Fa+DQF/waOJ/YZ06dgTqQWDkxfM+4lE1GW2XfYmw2JC9oqsL4ryViwm5LR0JybN
         mAybcjjvMz3IjNfHsSr/N2XP7ea6WF+e5FlPXa3ir0jSsqLppuEzadosrcpfEtWJMayJ
         hCxHi1EfLk+tvPKzXFcCub152EAQMYtyOjF7NgLXGe2rr4nrp7CxeGEacU4EcvPKmm2E
         Emeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797963574; x=1798568374;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7Gq7u/JgxjdSfu6qRXbS6HBeXXq1aUcS2tk3FxC7L08=;
        b=s+pePZEGLxLAyf7+obPqFkPir6OwxrY+flVeYC+a9VOZR9tWEUZolRhUZj9EkuF8/+
         bSyiZTuenr6udSikyLYSzE96sgkI59IsFkaGfQhNgSVV48ASZmlQreytgZQdn1+3DK56
         YE0gdRBIZ6sOhNBr4UzVAlDfn8xSdBdVTTkO1EBFO4VciG/tA62yuYI52wkCM1RAdCcV
         iZgBSIgkvvFcmnMEGK3PaiuWc4qCORwilAd4F3Zt+aFkikRpSSrtvRpW0UysdeSTS7VF
         AkaI+foFL0wFSxJ0vepFISvaDBzqJdUleYyGDDQAyardoH+e3iI2D3AJnxYyV2VAA/VI
         TRrA==
X-Forwarded-Encrypted: i=1; AL+hErHFOfNZQyVsaPEDlvBmhMA0OhgPY586J4zCfKCZmbgr5KOGyRYHLERL2XTzeUE7+4+1ltsIdBU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHqZvoLoEIUCfzfBBEmnfDEf352ODxSkDvPk0AnbMGnSQF3x7RR
	+ATSuiUJYhoD49zMk5yB3xM/mam2Oo4iF0c0VPzXkuYhNgHH3apeeSbcYW3ffG6nOB0=
X-Gm-Gg: AZFdTZcEZuA9h/nEsxsa1Bvhn8OkJ4xGJclGBCdeiI8FHncdxP/QWk2b3r+OMY1fwFL
	aLlbKCZXm053OsVnZZ7dcfyGNBo7lhS965gbelTM+4UMhZjI0fCHSc7N73W6WLIrxuocYlCV3aR
	rO9c3wK5ugHcINTTTsYEXXYcvsTjEg8RzBvE4aRHY+pkShdOJzGPPuBCBjkc0Hv+02LOBhUtTTK
	fzailWY2/NhZBmM+UvOauZH+Fj4nigQhg/YOWTk2VQQFN/zIz5Ur2fqgzqK02ON4bUcfUWch5i6
	u/M9aYovxKICTXR5+w8v452Qqvu7OGZz50IqNrscTCKsxG0cXI6aaHNXxZ9i1NjdpZuoSwM0Ksl
	CrcelGyKYemwlWXUQTsF/rWY/c3xn4P6IjRaNwkApol2N2GSsk3HfPeeaFAxBInbvpbiJXig6bb
	+96g+2nPecoiOuHgiSJ1xIz1xDUeVS1RKf9JcIK33zyuhryQoQfjo/xhaJ/gFiSYLkqmV+CQZ+D
	nAIf0CkL0Nfr6rbXhBTOKUzJLrSbowThB8+TSa0lxBCxaoBIFITZCNN2R6S0OpkL2Ksxy8i10hh
	FdSe2Q1halooQnJYOCJB5TSUsyx73r1w3pyeQAOT+RTzAdOnddp6lxJLRN8KT4WHZDjLe8zbBbk
	+EMauzubviFi+nLjhdC6Oe3KPcOZpsQIcMGLSS01b2Jo+id4Qa4VRgjoqEqxaZ6aiDZPaPHupTX
	plPo1UPgEl
X-Received: by 2002:a05:7301:9c87:b0:38a:c7c7:8f5b with SMTP id 5a478bee46e88-38b27880cfbmr3410139eec.12.1797963574427;
        Tue, 22 Dec 2026 10:19:34 -0800 (PST)
Received: from [10.61.97.38] ([155.98.132.6])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d047cd103sm3059975eec.0.2026.12.22.10.19.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 10:19:33 -0800 (PST)
Message-ID: <492f29db-aded-49be-9133-c07daee38cf2@kernel.dk>
Date: Tue, 22 Dec 2026 11:19:32 -0700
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
Subject: Re: [PATCH v3 0/2] io_uring: prevent mmap offset collisions for large
 zcrx and pbuf ids
To: Nikolai Dokutovich <ndokutovich@gmail.com>,
 Pavel Begunkov <asml.silence@gmail.com>
Cc: io-uring@vger.kernel.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261222181655.5280-1-ndokutovich@gmail.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261222181655.5280-1-ndokutovich@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/22/26 11:16 AM, Nikolai Dokutovich wrote:
> The two patches fix mmap offset collisions for large zcrx ifq IDs and
> provided-buffer bgids.  Both ID fields start at bit 16 and overlap the
> region-type bits in IORING_OFF_MMAP_MASK: mmap() of the zcrx offset
> returned by the kernel fails with -EINVAL (and some larger IDs decode as
> another region type), while for pbuf some bgids fail mmap() and others
> alias a lower ring.
> 
> Both fixes keep the existing offset format and cap the IDs instead of
> widening the encoding around IORING_OFF_MMAP_MASK:
> 
> - zcrx: every zcrx id is capped at IORING_ZCRX_MMAP_MAX_ID (2047), the
>   largest id in the contiguous range whose offset fits the 11 bits below
>   IORING_OFF_MMAP_MASK.
> - pbuf: IOU_PBUF_RING_MMAP registrations are rejected when bgid exceeds
>   IORING_OFF_PBUF_MAX_BGID (2047).  User-backed pbuf rings do not use the
>   kernel mmap offset and keep the 16-bit bgid range.

Looks good to me, it's what I had in mind when I suggested
simplifying this.

-- 
Jens Axboe

