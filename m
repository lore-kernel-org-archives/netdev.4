Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701248;
	b=jBnRXBw3uFQCHa1t1ZVx0gUSx91phwd74J8qTp+Exe76cL0xZGx/Mzwo9jCtZN/5ZvHO
	 69/Ju5fB7hzxA5dFyhXGX49TvvnKTovXOY5bucXtBA7b7lcPhUZO3rCY9H5x0r7QU+Ixd
	 IvFS1RT0il3qHpqJaqvQV0pZLvAxFphG4L12TNHMmVoXYHfuopMBufkYsLsbLPfH+NsF5
	 b8f9tTxrEWww787/HAnDnW0m4uUY1lXHEWJzO42K2NYcjDV+wqnIjoEhCJakwbus+i3g5
	 uHc4GCGQMh8EG9uUwCA0dgE6nrXhQ0FEXsMCAx98eXfk0aXAq/oIubu+JfAc3gvkbJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701248;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:Content-Type:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wY7S9+MhH9XVij9gjowgXWarjAoXw/hACnnTyp/o0+M=;
	b=uUwUVnsJI/gP/Fb6a6Oww7tRXCxz1J50LVOcjtwkHxmJqvPJJKc8TVBZobOzvTXcyFWq
	 J/SSgdjs+SxqS4eqr4locghhN2rUKFp9R2PtSufUmdSgkA7Kg5J+Cz/YB0286mZ6HJeW+
	 cvpgql5VyaAqJx4yFVZ6+I5J/cR+Vfc3nk9mvab5GBHOlzHwXomA4zaKAurCM5pAZrz5n
	 Za/G/jHxvDDq1xvLC+4xw/xbvwt7HFtQFi4jELT1NvQvyTL618Z5EBwjLYl+hiYd7psgB
	 gnDGOAe4YsHy8mOVtRLnPeXxCPC21lSuYzoDwKV02xO45SnStv4x++cRRCjwMxZ10jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=plRCHjoC;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 610E1606A33A
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 03:40:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 610E1606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=plRCHjoC
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b87a92c17eso5167042a12.3
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 19:40:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796701247; x=1797306047; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wY7S9+MhH9XVij9gjowgXWarjAoXw/hACnnTyp/o0+M=;
        b=plRCHjoCcV+mr2UvDNYVwdsyIRrzxRQ67PDeL6JovQiL98N1tp9tAAQj2yOo3BTuUY
         PN5YFSgSOTs9EtZkuCB+x2EJITtG/EaTaFsdNlPD4YxKGyi2oLr+40FsEZvSepE9YQx/
         pBcHm3PNnr6cUonM1qaoeLPPp8RCZ1DWzWd9IQ5c/pGLE4OzOwLHCbtzcWvndPBy/HtO
         COAFFEEtZpFIiIijiLQABMaJYs1xaog+2+A8ZJkBdqWFkVDJ/0ID2flAAcrtRTF1pRSO
         uprIye2m0XH1BlqU01PHWtIEhcI3WBY1JahBk1kbetgmghPMtQNLSI5m94w83f9Ecx+V
         95Vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701247; x=1797306047;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wY7S9+MhH9XVij9gjowgXWarjAoXw/hACnnTyp/o0+M=;
        b=pGFKHDbx7FTbTMzIztPCgU5KprjFsAzJXT3j9QCi6r7dNZ/DBk01thGQcGYSEExu+W
         nHfotF1mvxGcsNUDpx2QPSi2CZkay4u2BMVCRsb4yZJ9aAW55ohYER1yvWkQMuC2n622
         seGokjFV9KWBHSXryRTu9hckuW7Ih3c6eQTyy6k5QgjCrJ2093mXNTkUZa+0gVivs3fK
         6ipL5w+SHc8Y/U2l6ZXJPcak87X8L94Whr9kO2JedxFZss1MBHMzP3jjjokquBn6CjCY
         Ky+sXNB669RYScnHww1/qmkcyXIBThWJ15H9EMitoC57u+u+E/PHpcBOR73oTX+K+U6D
         oPFA==
X-Gm-Message-State: AB4q+uF/rSLQfUcLUxTpDPiuE5fJkwVi9xcuPpPLqz7WgQPJ53Lt+TCK
	/+SFVRGuMZuzg8J9MEawxYDZ1aKRpEdhMKPxnx4MxUkcCanOkUQY3X4E
X-Gm-Gg: AZFdTZfEeQX6ryR7E3taPs+YR87gNV50dGgVtV+z14U/KKW2alkzU6TGXbcA6uVGCts
	95sQEePHd8v2+6jgK+akHmbjQ9RlRISApWOPIU2RfmYjs5JPhtTHzRrcKKAir9kt9KiDPNgzoXq
	dDeXEWPp8lFuvR873RX0hgVkv3dpsE9z9sMHrGqRXDpkBjL8+qrcY48NZEAbViByawGjYIfWEDV
	fdjBhJwOl1PEYQAyowTX0WuF4SYlQ86kY0Bftj9vBrw6uFJpAcnTKc8dPFUYgknVvV1tlGDctqk
	E0fMocW+ElWAer/9lYqSbAJQ3kGZsQsD4Vbq0eLWWsFiXJeUa3o4cGE0NDmP/D3YzfiSnIJTjX3
	ffmu1U06f0KzCWjnHo4jHyZylKLkdvGNtFiRE+gX50+P4uLhBECGzhajEHOb3xOxJggmVSCugSD
	B2irCGEFyE4vqRC1puHjgoi+YYA8NZGDdj72WSX6cwgYPiTvjGyNkbZECWV3GYV96Rdanx/UV+K
	dnaCdr68c/XcUXkTHm/oxE0e/iW6uX8M36kRbKvUHLTrk85X8pgV4k/a46esyM4Acul6+o9vVtP
	OkMqcVavBQyyw5aA01hkHvrD0phTAyX2qYT9W6n974bgH8I/T9Z1qbtZBWxMwttFZLsSjC9fa2c
	=
X-Received: by 2002:a05:6402:5410:b0:6bc:a8dc:54d9 with SMTP id 4fb4d7f45d1cf-6bcc192c276mr6957053a12.22.1796701246664;
        Mon, 07 Dec 2026 19:40:46 -0800 (PST)
Received: from dau-home-pc.. ([95.139.238.191])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bd749898e2sm45452a12.8.2026.12.07.19.40.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:40:44 -0800 (PST)
From: Anton Danilov <littlesmilingcloud@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	davem@davemloft.net,
	horms@kernel.org,
	dsahern@kernel.org,
	willemb@google.com,
	idosch@nvidia.com,
	fw@strlen.de,
	u9012063@gmail.com,
	mvohra@vmware.com,
	matthias.may@westermo.com,
	mazin@getstate.dev,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v8 4/5] ip6_gre: go by the inner protocol behind VLAN tags in ip6erspan
Date: Tue,  8 Dec 2026 06:40:09 +0300
Message-ID: <20261208034018.216108-4-littlesmilingcloud@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <179630154270.3146.6100860750270294903@kernel.org>
References: <20261202123613.1708463-5-littlesmilingcloud@gmail.com> <179630154270.3146.6100860750270294903@kernel.org>
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

I confirmed the PMTU issue on the v8 base (3a3cf3118f1f) and
repeated the delivery-boundary check on updated net-next d61ae230f2f0
with and without the full v9 series. With native ip6erspan v1,
underlay MTU 1400 and encaplimit none, the limits were identical for
inner IPv4 (DF set) and IPv6 on both fresh kernels. These are full
inner IP packet sizes in bytes.

                       Largest delivered   First dropped
  Untagged                          1330            1331
  One 802.1Q tag                    1326            1327

The advertised MTU remained 1338 on the fresh base and v9. The earlier
v8 test also showed a difference in feedback for tagged IPv4: the
base sent no ICMPv4 Frag Needed, while v8 sent one advertising 1338.
Retrying at exactly 1338 bytes produced another Frag Needed with the
same MTU. The v9 cover and patch 4 message disclose this remaining
PMTU issue; the series does not claim to fix that advertised value.

Thanks,
Anton
