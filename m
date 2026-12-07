Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796669673;
	b=2UcImeUwphfUAiFbWBuAWg/97ats8yjAUl4YC7xB5lhIF9tRhZysoevMcdp6VMQQ9naQ
	 vUK4isRnI0s3jRM6seTNV51jYj3wPBiY2AIs8eVna4fFqXf8A2ngAZ9ZejgUn0525kEWv
	 8lJmakdSEI9OLvJ/esEruhkxHxB2s3RLBh9Bm3zMXXBkCzqduARD36WtGoeLjMks6ZWKv
	 7eErWfspyVDvvHnxJmeOw7ZCPujyVneL9joT6mIBFEAVPY6855vL0Vxo6/COSCar0873W
	 trKvdz3FVByQWQpvKusk2+HojeNCyTplGnBUM/0MlGNOobgOT/zwgtXJg6aiYlJjFuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796669673;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-DetectorID-Processed:
	 Content-Type;
	bh=0KlMSiew5ok/tsg/PrFfNRFb29oDR54f69fk4GgPZEM=;
	b=YO+ednMg0zVEFXrJM4LBOwydgVZPZDEcKAxxbXcsw7651+LBN0HUSR4lKNr0KcMpMZfH
	 qqikjgFV2H3XMAwf6nT/XA81qf8hTHOA3eowQfKNj4YHjCJ0fLquWD+ecGIQLWrQ9MSf1
	 JFafTDJA8tGA+XctA/hL4R18d67y5JD0VFHvSnOwWigZmexDNAHFcnL7uJmGvUhSjrUfZ
	 o2uRpBHeplFgU+G1fVvaQ1NU0b1LHTIHribSQnXhk0NGpWHiaoOnk2X8rMDmyYz6bOw+k
	 H/MSmNk1kDO8anN46aaApuk+hp5i6EBKbg+RFudRt8RUxYbkpekH7gSmnCDTHIC4ocg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=B4DaibtZ;
	arc=none smtp.remote-ip=209.85.214.227
Received: from mail-pl1-f227.google.com (mail-pl1-f227.google.com [209.85.214.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF4FB606A687
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 18:54:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF4FB606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=B4DaibtZ
Received: by mail-pl1-f227.google.com with SMTP id d9443c01a7336-2f04e3bf46dso32677005ad.2
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 10:54:30 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796669670; x=1797274470;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:dkim-signature:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0KlMSiew5ok/tsg/PrFfNRFb29oDR54f69fk4GgPZEM=;
        b=SpvkIjcf2iJR4KQ0TOcZatALlYA4Mxj95YFYgMbxxozsd/A4UkYpV+SeTkNeWy2+wS
         TPk1kHT+ioE8T8Yvo27BPUXh3tncfvBnHcWlX9nNaxbDdeN3eOOBRW+LmTnaarbBnpil
         hLm3aTcTQERyM5wrdxql4loaEKcKwIBcRH0h9gSxYiKSOejyo0Frf+2g4Kumv2c1sOx3
         APwWmwuGDWRvlzlXfoUcgSux2njFrT6aLcFwRGhsZn/Y8BKqNU/NPyZMXsEfvZ5UH8ev
         DSey7mZoBuHQ9edSlCUL+rQP/Q9Cw/k44ZF6v3hsEjGB9jUXRUby96q5mP6OCQAu51Uo
         zRjA==
X-Forwarded-Encrypted: i=1; AL+hErH9cvmXMX2nWHpBPvfHknQo5gat1S4ZBZkWQy2V2iUUNEzlmI3onR1MDHTPZDQoGGXKeE9k3Io=@vger.kernel.org
X-Gm-Message-State: AB4q+uGjjGaZgTyeA9wivcEUGLrP5ZrN0I8fX0RbmtqClFMTNw2WlKCg
	Xt7bljCBQFS4vgVzBuLzfvZG4po0VeCCfSQqMfeJ2tZjMpypyLf8q7jjLFsl2eEXEaJ/5LT2TyE
	lZ/5IgdbBEUfQuIqkwjJH45PEjimemkters6CDIIo+HXz/mQx/EFe8vHz+CqyXZ00PUju0yFD87
	auETgenSNCxfpH795q1B593K1I+L7ONdAbomMqJdyOaaSNhsyHDFYFXldcAk74lelZt3wqqp7e0
	3jGP9BaW0I=
X-Gm-Gg: AZFdTZcVjw+h6RdiGwKKBrfGrvcnFE3q8Lde9sYOQj46k71MhD91hsSkZs0dFAWfOah
	BmFTaDJbQ91aM90CC8voK2xLUi8jpoFmN7ROKU25epfeiUOU8bUDxgPF8uTwvT5a22rLWbp0Wfo
	MfYsUlljIaHdHmQq+gH942YzLUJOhyX6YXyfLmcEEIoUZOtehWh9ojeEy7XKOCyF7cHcFb6PdvM
	wyourC1aDzgDVAxzG35vL3bgDOlv6saWVQgLGzHqh5KCBNk3HR7TbNybmnbsJgHDuEn81RfIueH
	kT2M6R7qAAHUlfWTIeCohlUgtCaqqSr9t9az7xgskbkpEO4MyAjQXiswNdK/pEL66puWkBfZ6uF
	u8gY5LFmRBRcDfUJtsKOLFcu3kMhQy0POZX+MEceolHTGQhMgzDrx+zGmQKiR7eyuNlADKTFzFb
	O/WtOh+ggJ93yl7erInRnG8kYKsvbst2foAeE=
X-Received: by 2002:a17:90b:4f42:b0:3b5:dd3e:91d4 with SMTP id 98e67ed59e1d1-3b5e0656d0amr10507921a91.30.1796669669904;
        Mon, 07 Dec 2026 10:54:29 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-27.dlp.protect.broadcom.com. [144.49.247.27])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b84e49f785sm34103a91.1.2026.12.07.10.54.29
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 07 Dec 2026 10:54:29 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4a35e1d2dddso27743615e9.0
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 10:54:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796669668; x=1797274468; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0KlMSiew5ok/tsg/PrFfNRFb29oDR54f69fk4GgPZEM=;
        b=B4DaibtZZr/S2ZaDM8AUbiAsV9xnqjMx7vgeNcbXjdDTwsYDvpHfYocBRi3xH1GqQ1
         s8KLYdxe5jrrjrY5YK2xm9kli8QCZaPleyfzr2dT+qJzaY3pVb9aVbAAmiMK00JkGChl
         anBW67yzXZCVTVZF3i14MECITQldIss15gt3s=
X-Forwarded-Encrypted: i=1; AL+hErHERE5XgIzBmrxZxiiaSo/a+gbepffypxk9wDZdmPCyqGtX4NaAJBWKD/x8+eWbaicT7QqzVj0=@vger.kernel.org
X-Received: by 2002:a05:6402:5019:b0:6b6:fec8:d0a8 with SMTP id 4fb4d7f45d1cf-6bcc125e654mr6653257a12.43.1796669191204;
        Mon, 07 Dec 2026 10:46:31 -0800 (PST)
X-Received: by 2002:a05:6402:5019:b0:6b6:fec8:d0a8 with SMTP id
 4fb4d7f45d1cf-6bcc125e654mr6653239a12.43.1796669190805; Mon, 07 Dec 2026
 10:46:30 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207031637.42671-1-narcisav.kernel@gmail.com>
In-Reply-To: <20261207031637.42671-1-narcisav.kernel@gmail.com>
From: Michael Chan <michael.chan@broadcom.com>
Date: Mon, 7 Dec 2026 10:46:18 -0800
X-Gm-Features: Aa3M54qt3waQh8_KO13g6a_iuK76s_Rz950mSIO5fXnVPdXS1pmacnvzuTMz7-o
Message-ID: <CACKFLikvwoVbWqOMhsLyMqHtXwrF7Ra-TguVhU-vwBPkdfUwWQ@mail.gmail.com>
Subject: Re: [PATCH net v4] eth: bnxt: split TX buffers that don't fit in a
 single BD
To: Narcisa Vasile <narcisav.kernel@gmail.com>
Cc: Pavan Chebbi <pavan.chebbi@broadcom.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Coco Li <lixiaoyan@google.com>, 
	Stanislav Fomichev <sdf@fomichev.me>, Joe Damato <joe@dama.to>, netdev@vger.kernel.org, 
	stable@vger.kernel.org
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Content-Type: multipart/signed; protocol="application/pkcs7-signature"; micalg=sha-256;
	boundary="000000000000586d9d06620fc1ff"

--000000000000586d9d06620fc1ff
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 6, 2026 at 7:16=E2=80=AFPM Narcisa Vasile <narcisav.kernel@gmai=
l.com> wrote:
>
> The TX BD length field is 16 bits wide. Since BIG TCP raised
> tso_max_size to GSO_MAX_SIZE, skbs can exceed 64KB.
> A single frag can be 64KB or larger, e.g. with MSG_ZEROCOPY from a huge
> page or in the case of a frag filling a whole 64KB page on arm64.
>
> The driver silently truncates the length of these oversized buffers.
> For example, a 65536 byte frag becomes a zero length BD, so the NIC sends
> malformed LSO packets or stalls the TX queue.
>
> Split these buffers over multiple BDs, at the largest 4KB multiple that
> fits a BD (0xF000), so that a 64KB frag (e.g. a full page on 64KB-page
> systems) becomes 60KB + 4KB rather than ending with a 1-byte BD.
>
> Splitting can add up to 8 BDs to a GSO_MAX_SIZE skb. Raise the minimum
> TX ring size (BNXT_MIN_TX_DESC_CNT) and the point at which the TX queue
> is stopped, so that a packet of the largest size always fits. With
> MAX_SKB_FRAGS at 17, the minimum TX ring size grows from 19 to 27 BDs.
>
> With CONFIG_MAX_SKB_FRAGS raised above the default, an skb can need more
> data BDs than a packet can have, either because splitting added BDs or
> because it has more than TX_MAX_FRAGS frags. Clear the GSO features of
> such skbs in bnxt_features_check() so the stack segments them.
> Also drop skbs that still need more than TX_MAX_FRAGS data BDs in
> bnxt_start_xmit(), so that the BD count in the long BD never wraps.
> The check in bnxt_features_check() is not enough, since the skb size can
> be modified afterwards. For example, validate_xmit_vlan() can push a
> 4-byte VLAN tag into the head after bnxt_features_check() has counted the
> BDs.
>
> Found by enabling BIG TCP on a Broadcom NIC host.
> Tested on x86_64 with the tso.py selftest and with tcp_mmap sending
> MSG_ZEROCOPY BIG TCP traffic with frags larger than 64KB.
>
> This patch relies on commit 3cb430e62c83 ("net: bnxt: Use dma_unmap_len
> for TX completion unmapping"), so it can only be backported to stable
> trees as far back as 7.1.
>
> Fixes: b6488b161ab2 ("bnxt: Use generic HBH removal helper in tx path")
> Cc: stable@vger.kernel.org # 7.1.x
> Signed-off-by: Narcisa Vasile <narcisav.kernel@gmail.com>
> ---
> v4:
>  - bring back the TX_MAX_FRAGS check in bnxt_start_xmit(), the skb can
>    still change after bnxt_features_check() (e.g. a SW VLAN push) and
>    only xmit sees the final skb (Sashiko)
>  - update the commit message
>

If the check in bnxt_start_xmit() is really needed for a rare case,
should we linearize the SKB instead of dropping it?  We already have
the code block to linearize, so we can just add some logic to that
code block to cover this case.  Thanks.

--000000000000586d9d06620fc1ff
Content-Type: application/pkcs7-signature; name="smime.p7s"
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="smime.p7s"
Content-Description: S/MIME Cryptographic Signature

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
DPVtLUtep/P3evQuAtTQRaKedjamBcUpJ7qUhBuv/Z07LlLIlB/vfNSPWe1V+njTezc8m3VfvNEC
qEpXasPSfDgfcuUhcPR+7++oUDaTt9iqGFOjwiURxx08pL6ogSuiT41O4Xu7msabnUE6RY0O0xR5
5UGwbpC1QSmnBq7TAy8oQg/nNw4vowEh3S2lmjdHCOdR270Ygd7jet8WQKa5ia4ZK4QdkS8+5uLt
rMMRyM3QurndiZZJBipjPvEWJR/+jod8867f3n0CAwEAAaOCAd0wggHZMA4GA1UdDwEB/wQEAwIF
oDAMBgNVHRMBAf8EAjAAMIGTBggrBgEFBQcBAQSBhjCBgzBGBggrBgEFBQcwAoY6aHR0cDovL3Nl
Y3VyZS5nbG9iYWxzaWduLmNvbS9jYWNlcnQvZ3NnY2NyNnNtaW1lY2EyMDIzLmNydDA5BggrBgEF
BQcwAYYtaHR0cDovL29jc3AuZ2xvYmFsc2lnbi5jb20vZ3NnY2NyNnNtaW1lY2EyMDIzMGUGA1Ud
IAReMFwwCQYHZ4EMAQUDAzALBgkrBgEEAaAyASgwQgYKKwYBBAGgMgoDAjA0MDIGCCsGAQUFBwIB
FiZodHRwczovL3d3dy5nbG9iYWxzaWduLmNvbS9yZXBvc2l0b3J5LzBBBgNVHR8EOjA4MDagNKAy
hjBodHRwOi8vY3JsLmdsb2JhbHNpZ24uY29tL2dzZ2NjcjZzbWltZWNhMjAyMy5jcmwwJAYDVR0R
BB0wG4EZbWljaGFlbC5jaGFuQGJyb2FkY29tLmNvbTATBgNVHSUEDDAKBggrBgEFBQcDBDAfBgNV
HSMEGDAWgBQAKTaeXHq6D68tUC3boCOFGLCgkjAdBgNVHQ4EFgQUJbO/Fi7RhZHYmATVQf6NlAH2
qUcwDQYJKoZIhvcNAQELBQADggIBABcLQEF8mPE9o6GHJd52vmHFsKsf8vRmdMEouFxrW+GhXXzg
2/AqqhXeeFZki82D6/5VAPkeVcgDeGZ43Bv89GHnjh/Vv0iCUGHgClZezpWdKCAXkn698xoh1+Wx
K/c/SHMqGWfBSVm1ygKAWkmzJLF/rd4vUE0pjvZVBpNSVkjXgc80dTZcs7OvoFnt14UgvjuYe+Ia
H/ux6819kbi0Tmmj5LwSZW8GXw3zcPmAyEYc0ZDCZk9QckL5yPzMlTAsy0Q+NMVpJ8onLj/mHgTk
Ev8zt1OUE8MlXZj2+wgVY+az2T8rGmqRU2iOzRlJnc86qVwuwjL9AA9v4R13Yt8zYyA7jL0NiBNP
WaOSajKBB5Z/4ZVtcvOMILD1+G+CVZX7GUWERT9NRXw/SyIEMU59lFbuvy4zxe3+RbOleCgp3pze
q8HE2p9rkOJT3MkCNLxe+ij4RytIvPQXACsZeLdfTDUnjeXCDDJ9KugVhuqMelAZc4NissPz8FOn
2NK++r5/QamlFqYRhsFxSBIvhkh2Q/hD3/zy4j17Yf/FUje5uyg03FblSBOk2WYpRpXEuCpyn5pb
bYVIzfhQJgwGfO+L8BAeZIFjO1QL3s/zzn+RBlTl4wdDzh8L9eS+QEDhMcSsqb4fFRDbsoVuRjpx
R5MunSUzk4GcmmM19m7oHhPGeKwIMYICVzCCAlMCAQEwYjBSMQswCQYDVQQGEwJCRTEZMBcGA1UE
ChMQR2xvYmFsU2lnbiBudi1zYTEoMCYGA1UEAxMfR2xvYmFsU2lnbiBHQ0MgUjYgU01JTUUgQ0Eg
MjAyMwIMZh03KTi4m/vsqWZxMA0GCWCGSAFlAwQCAQUAoIHHMC8GCSqGSIb3DQEJBDEiBCBLmEgL
ki/kbYrdVVOa/itvNQosjH2XXaJxFRRdtJu8ajAYBgkqhkiG9w0BCQMxCwYJKoZIhvcNAQcBMBwG
CSqGSIb3DQEJBTEPFw0yNjEyMDcxODU0MjhaMFwGCSqGSIb3DQEJDzFPME0wCwYJYIZIAWUDBAEq
MAsGCWCGSAFlAwQBFjALBglghkgBZQMEAQIwCgYIKoZIhvcNAwcwCwYJKoZIhvcNAQEHMAsGCWCG
SAFlAwQCATANBgkqhkiG9w0BAQEFAASCAQBuMLaIdGqUJ4V9QcL091jXbkwTzMpEo/Wv+d84kyM7
7FwNhmwqC7WPXrIFK4+CyHu4WW49SBpgrOTxDvbtUl7szUZ2W/v57dGIbG0h0EbcjWi48/NHcden
GomkGaUKUoeRq7RNCSRyW/ti84gTrCS1vHH+1kRIaloJECeYspCLcHJjttrHZIbToyzeeZOcA2LP
6B8jy66sTeVP3dwlHfS2G0ieu4xK875v6MIeai8jb80ofN6806d3qe1a44USsU6ajhlfNs0KF7fO
Ga74ZcpreCoQBZNw4OF+3WqzVMxdVTogTghv8ko+w6SspzJYuXanS1ReZLn3aDn6YfhRPlrC
--000000000000586d9d06620fc1ff--
