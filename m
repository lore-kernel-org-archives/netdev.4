Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.189.83
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798559802;
	b=XDSIwBMz1QmR0yiebFvuYEWUldZaY3SJd0uTgkDKtMZO23nkHtxn9bg9EIPDTDoaIkDn
	 Li0w8LrmZVWlAWEOvYVk8lF2fAnsC9ZWszSeFkU/8LNSZf/IHB9Ka/y2ymQLtlrekncrr
	 c+rmMmszULR2WJusNWz32hbkz3K23BWgsx37KjaENLon/j0D3ufuNKT9y+/9mp0UA04t+
	 g6/4KjT+Jl1Dt7hGX3ba2lFOqlzkXqVMW0CkK8i1yyz47bBz+T/tmkDnEJj7JiNnpVPKn
	 GkA1npjVrSZhCsmZUvNY9oAh9bSWrAKpJDJ2kO4oy5yqWLlqdQIx0/5iEOeqTonTijg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798559802;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=BQ3jdE2mw7Zh1HqJjXe7uvKClfsnr0mG2sgZQYzzcXs=;
	b=e/OfANna5x8ItkWcYxfZGMSK1a6810c3S3n1jKQsro19wopAEP4DcvexpI24t+0cyAv8
	 ESTNObWz3rtKPsylc0yr+GLaYTGNy7PfXShPHYGUyJtZs9fvdUtI5boexvcEn61RfmLws
	 W/oe+2ZnKNvx1XQj5RpukQoz31+GhPvwCn1gkp38S4PsyWrNRzMfhsjWexdb1F3jA2DOK
	 dY7TiY8Tl+fvUhSjudacQRg+cUFqLzFVJSrMayQp9pwkVnnA7vrlFPf29Zd8fhvzTlfcp
	 V9lVrUyvzrcOY7yMXpPzC7h/LJ/29ea1xaMW3WkKzULUo2xO9wYa6JQD1FWcy9a1mfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=edJ1TSZV;
	arc=none smtp.remote-ip=66.163.189.83
Received: from sonic306-21.consmr.mail.ne1.yahoo.com (sonic306-21.consmr.mail.ne1.yahoo.com [66.163.189.83])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25108606A31F
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 15:56:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25108606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=edJ1TSZV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1798559801; bh=BQ3jdE2mw7Zh1HqJjXe7uvKClfsnr0mG2sgZQYzzcXs=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=edJ1TSZVBR4X/bWj61c8UDruHZInTRuLIVfaqUKmRvEeUiatx5+0sy2WEHF8D0dA9ldpWwxcpnB
 pIUOYp+I6yKaVVfEbCqWjWQrcY6JS2DIzkMEQdcijvZXhKnNC1I9Kvvhlinh8KCtSuDVeETtkwo0+
 BIpYqu0HESwPY7m/xHxc1NQQoegIIXjnIRINeX5SAIdiildoob7KUaM7i0gMrLQ9wyZTiZkS5VCyN
 y1jojyoRfj1E48m3KF6Z4lqVYBf3wyytcNy6q0XKMY9P4MXgYvBUnx1bZzWgz35Fk8QUiAlW9sZXn
 AU14hauOFELig9uTxomizn7o+pYKCsR/A8Kg==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1798559801; bh=qOnD3xp+/d66NlxiF3qzI6HgsIXJ5qCixHVL7Zuv0pe=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=Z+N3cfZfPVpZ8z/EtJUFkzDu4rD
 dnJH28JTKhgRjPIGl68IIzBgNhL0Jm1Chu+qYU3rMZEkrWotL+8CzOAvwqMAJaEJuOx8AsD5CFs6N
 EUqrhJM8JQ19/e6DLJWijwvtjXqfGJP/P6/16gsM3tZUHN+PAUEHwdfdRaitsx2etJHwvtI1A4M76
 Ydadhibfn0R9VS3YLzsgDgVfPIye+urKPgS5YQ1f2tYTdTd9S3DvDld/BqYu/nQEI5jlHON3T8fFF
 nrqQjzTdNZb6hCT5o5WR2iY7bOPgGyzB4t+tzKvxxj3JEFh8cGlS/ZkPE9hCxCzbC68vMQISQaiz7
 v6TwMfg==
X-YMail-OSG: 97Oq4GkVM1m9s3SAa8KUhQqKwqtAbgF9qcK_wqZxlcH7vJ5qjZhIjfJ6KLynGtC
 0qYLNY1tUoMbj9amqP9news4WU_8bIzYYjxvXiBjCLgyul9cZBPt.FohysxDlHgO5LVw5hSWW4DJ
 arb7.XZJmKPsBW79hb2.3d2bBTYZxjvX_cl83l_rII2VVJtf.1fRP20Xt4nLEQjd2L9o6XwprHgx
 Efq4ZJAoKtkEQmZyAYbSBMTkMxwS9HXCe0BblbuLjkqePzgiW92oGJ4aCyXZnVG.EauvuIwl8nEN
 dAB9aBcw.AIyb_ByCZFAmYoneSbK3Lp_JDaHQqm3GrxQG3rMVzK.Pj.rGyKGA.2jJyII.Buz4j99
 Sh2w6bUAyKm9oJi3VgZCvQd13GnXLtsippFgUT3SwJhbUA7FHt2yU3a.cjJJ4LTY3Atgb6J6l6Fn
 9etMZ4rrT790YSLSusuqjAzCFnR1KACFakenQfYFUTcD4A7Krjqdol9MqN3INoLUJ2UHNZGq9eR0
 Zr1nVhAu7E_626LLhGeOnJ.CegH7qehPuM2i77cVksHi66UZYWdjRmZ6VCyD63Gq35_0X6W_NiwF
 nMkF4EsVZnKtr7Hd9uCcbOGN65KblSZKn73kQM_kjW0mNttrAPCRtnV6M4yRvgIaahSBfkpcqpof
 zA_HLjlslMbGRtQ06vjoYprEHoMKcsa4TWK68fHqC2GCE_ldb07neOn9Z3JpP1uus9nN4Cf.oBzm
 AxGqGO5bOFFBT3TlbDWGzYllEYLDZ9KJIEWsSbU8Dq0tRdzyzba1lX5EaaU24wvQWRGp9hKMTtps
 jf59VlaERsjpNz4EHahd8zTAXeRaRek0EQMbUoBDQu_rBAGRyR00Op6EP_ryAjUvlnhrYTQOdi77
 fkVne1CHi7Spz57Gf7usbGIVXROoA1qaPRAQ.Yf70ulC_aUOqaYwFXNoFl0Wa7Zh1XnuyZxX3MYI
 IVazJ.SMuKHxCIZ6X7abhVF5GFuX_axKgAFd3oRrUF8vxrtdG.x29BMV9BnB9j65PkZ_6RR7Znig
 P6xd_O8eUjw7x1E6PPw.e2m2N3EVKvaAXxfUVf29xKzs61etdRg3C5_JGmCYDRR3AcVL5Xy5a7Jj
 sYT9yWcEsnYVjgtHXEU54cwJRtH8K5PktCMMG6beHxDJyAZ4lZT4_2o6j8Kl.8PCqiJzc.VmCo2A
 BJE31N9Zpp005QzsmRxccVO1tWHhO0cxJ_rWjrKkf2Bknu5_u0fZn034Goglcc0KOxWgcXqC6Yc1
 FvYyQ_1ap.wonEBRZLgnyyYU9RsuEXT9.q7bY4wgX83tsIlmYFfdtitWMYjEoIdjUjMRmOhdscWJ
 zcrNMKttxSXQ8xjf9HF85ZAKG5js.TK.ZljI.yJc03W.tPDGLLQCRyeDVMjm7pjq0OnXR_hqz2p2
 sPX6NiT8qJkSCAKG7iu6rETspgu_PTSIuTRKrqG4wVrreL9Iz16KVIGAMDAzbZr9h4m.Xypjkyh4
 lOK3k9f2m.jbOnqvIduhAmoLU3iBWikfEIjUwquI0HDt5XDdFBzdSESRUTpXi7KiIivj6bmch9BV
 8cTtg0VtLHHlcW4SttjUPDKh.1NtEXJ6e9LKya2CJWQDawAt8Dhh3gv2MZFr41MHUnkrGmw_0GiP
 ML3zoawas0jQ92x33GPfixgIdlCM3JRGoqW6egh1egokmCCEsD_0FK07EdJ6HCYST30qlTKy2p2t
 36f2YyBoM.EMXSBjB36p9cw16AOB2_om7.DzR6N_jrx_4yB0Z44LKQyZjM71S.JfNZu7r48ko12b
 TL2tCE.isteBgJiV4mxcVWtzEx6V9Mvb5UHNuQjxdXOoWU37PljhiBsmUmf8oOGNnLTLgAbA0wtk
 9nb7vnPBVgPzVwNpPe3WFgH7Jj6fR50Bp7tr5y1a71EUL2AYLIrSUbMGrFlMVLjlF7CXym_EDjGu
 7ZuZZMGyIQ3WxCm7.RYEj8mm5ISFpaj8oJHO1xuId8f15mhBRwJUAW1u2gBrQFOtC6gE97ploMUV
 Bxrxl04HyryQquCHnqgxtO9PsiUS2uV9MObEqhmfxhpGjvy6YAbim.LQPbwX2EMy3VEIsK0ti4oj
 DRLVgCEqy4DTZRuBNSvlyn5poCkBe5CI0_he170GpMaP1mq4hZusDbkjNXyHpL2CxMWCj8kyr0oF
 nfMDpnV3zlV7D.LQhRyC7v9Nu1MVL6YQ_coGZZ2ZGGlS5D9AnUYgc2web4.sZ2D.eieikwP4K34v
 hF7psis6vUw8KX9ahceksSz3X2KkUYFcWVayjAIf6bSPcOpu7q32KrMTwWSmR.JADSYYdoezrBo_
 JsL3sbnJEvhbHMvzxz9Q1sR2HTJ7W4EHemD0-
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: 5352fd4b-1a8b-4c34-a652-1e5590eace30
Received: from sonic.gate.mail.ne1.yahoo.com by sonic306.consmr.mail.ne1.yahoo.com with HTTP; Tue, 29 Dec 2026 15:56:41 +0000
Received: by hermes--production-ir2-7c4859dc89-7fxqz (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID f44e112fad9bc76bc8f1ee5e4a80c7b1;
          Tue, 29 Dec 2026 15:56:39 +0000 (UTC)
Message-ID: <b47b66bf-4a7c-494c-8a10-99d05c77dc4d@yahoo.com>
Date: Tue, 29 Dec 2026 16:56:35 +0100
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
Subject: Re: [PATCH net-next] net: dsa: realtek: rtl8365mb: decode jam table
 magic values
To: Luiz Angelo Daros de Luca <luizluca@gmail.com>,
 Linus Walleij <linusw@kernel.org>, =?UTF-8?Q?Alvin_=C5=A0ipraga?=
 <alvin.sipraga@analog.com>, Andrew Lunn <andrew@lunn.ch>,
 Vladimir Oltean <olteanv@gmail.com>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org
References: <20261229-realtek_jamtable-v1-1-e99fccc08780@gmail.com>
Content-Language: pl
From: Mieczyslaw Nalewaj <namiltd@yahoo.com>
In-Reply-To: <20261229-realtek_jamtable-v1-1-e99fccc08780@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.yahoo

On 12/29/2026 2:45 PM, Luiz Angelo Daros de Luca wrote:
> The current RTL8365MB jam table is composed mostly of raw
> register/value pairs lifted from the vendor driver, using magic
> constants with no semantic description.
> 
> Replace the hardcoded values with properly named register definitions
> and bitfield masks to encode fields explicitly.
> 
> Document potential overlap in TX delay configuration between
> RTL8365MB_EXT_TXC_DLY_REG (jam table) and
> RTL8365MB_EXT_RGMXF_REG[012] (rtl8365mb_ext_config_rgmii()).
> 
> Update RTL8365MB_DIGITAL_INTERFACE_SELECT_MODE_MASK() to use the newly
> added RTL8365MB_DIGITAL_INTERFACE_SELECT_GMII_[012]_MASK definitions
> instead of shift arithmetic. Return 0x0 for out-of-range interfaces to
> match RTL8365MB_DIGITAL_INTERFACE_SELECT_REG().
> 
> No functional change is intended. The values written to hardware remain
> identical to the previous implementation.
> 
> Signed-off-by: Luiz Angelo Daros de Luca <luizluca@gmail.com>
Hi Luiz,
Just a quick heads-up: net-next is currently closed until January 4th, so you'll
need to resend this once the tree reopens. I'm sitting on a few patches of my own
waiting for the 4th as well!

Thanks,
