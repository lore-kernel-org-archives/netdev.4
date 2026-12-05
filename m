Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796492365;
	b=MB/uv6KKmES6k3dYp0JGOO2UHpkdRrtxvz3a6qJJBW1itc4MretU8ts57JJOIscNhfXf
	 ojCvpHGu4eE7JR+Og+/ALshwdFjusTFtnzZKKtOmmKE/a7PF9BpnWbU3+35qK1Pi+kcF0
	 tpJcx6SOGDt5jqEwiUVXkPSv4GCsT5fPqxfJu7B0J9UjjMqh1wdjc4LmUcYAi0krin5Ld
	 RtpAtS3pECwo6BTbykPSPjp1WPRqU3yF9iDNwrRXrxiRJt5uGKYQULWX0TBsXGZ6aQgDu
	 ffVgei4A8lVAbQUp6BjklvrbQFkK/xfyoADhD8U5aAvsoS1EMAae+62F7dESjaDQoaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796492365;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=v2O2gKmvEhVin+xEmUHZda6o3Zlp56lYSdvdb6qXjBk=;
	b=4/aOoRX1ojUE4ivk9fxrlhIvT8j0zzijXXlw4lQ3cgGoWbG5eGqGMoMEftEeiKEISWQj
	 Yt88hlby4lFMHRMvGzknhrwBvgdFEkC2NZtVuyfnFUOFec8S+L+2WtFHoNyOswi/5kNUc
	 CEUp0Oda+qYeJ4F2f4KI88AYD+92/LjhUyOKjYpxkcrWkUmOq4ZvdCUbNy7Ydqu+sW317
	 54vLp0dfRDWNGQinLpokO6ghWCtmHsOEPuC1ZjBuRM4QjI6BjQn78GO8wbdCuYEshugvx
	 OjjPRrhjuXfVU/qZsjW1RARk/NCJE1lXFTddiOnj0Q9fsBWlFKnTIO892tMqwqzZBcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mX7YBNyC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Lrv9l1ZZ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC96E606A31F
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 17:39:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC96E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mX7YBNyC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Lrv9l1ZZ
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B5GmZEc3960297
	for <netdev@vger.kernel.org>; Sat, 5 Dec 2026 17:39:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=v2O2gKmvEhVin+xEmUHZda6o
	3Zlp56lYSdvdb6qXjBk=; b=mX7YBNyCuDSjrxNBb1ndzM1HikwGYgharHY8913o
	ugd2qDqSkOK1HlOtdboEG/hGO3Zi1+hnXXVPIUJdOx2yfp/kb2fnKVSL78Spcxcb
	1ZyppFz19W8HLSCMgMh23n7/1gySZEFtpcXaFq4Zkk9bQFx2SXfcAVjG9zic8P6+
	N3/8iqUm5/+PcvQunLYH1w8yrcE45W8yO1I5Fi65S1sdzQ6uAGmR77n6/x1mHGL6
	PB977yYXjP9GO6eUcDPLI0YwgGKCmhATJDA2b7QuVbcrKal1YQAft9aFTNNlpl5S
	dNDtAQ0c9uPnkYAW+5gX0PiHSnMG65Ep1+AhGMJGwVxbdA==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbpr1hu7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Sat, 05 Dec 2026 17:39:23 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-99e13604fb3so1380152241.1
        for <netdev@vger.kernel.org>; Sat, 05 Dec 2026 09:39:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796492363; x=1797097163; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=v2O2gKmvEhVin+xEmUHZda6o3Zlp56lYSdvdb6qXjBk=;
        b=Lrv9l1ZZ5d+EIO58rDwxHtwYAt5Jp37ivn2f4LpLsOEg2F5/06FYiXdN50jcKJ82rN
         RjErd9xx/WmyO7I25YeaEcM2GgN+ED/pvCgnKhFOmjR16hDWuzX1lq4djZySL/mhmuOT
         GdoRAJhWJ5/SYjceefp4ZEjPEY3ZWWGA8Ig4xtNWLKx5F4FBCIpVQcxecuTOcEqin6Oe
         4rrHPn7Dh2TByhoF0oUjjIj62E4blRXCSUtOcFACIVAhd/cc7kT1K/LpircHQYZngEqk
         XJhX1jzcxt04oY9tb6jB633+wdvAwMnNX6Ojc1NU1yY9L1rA9wT9pZU4F0OZ4un7RGvm
         +tOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796492363; x=1797097163;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v2O2gKmvEhVin+xEmUHZda6o3Zlp56lYSdvdb6qXjBk=;
        b=oa1OdNC1byn0s7d+Bs/5qaDpCkVxbRgxhskJST0i3TJfr61niHhMWlg50JKHbqJhD2
         Pkgc9YaJpbOnekztvUOPKtoTnQ571CN6lAjhcHZxeOYhQI3wPQB/Hu5v62GfVenHcZHY
         xxjZZX5gagHYhe7Tz4k4tj+zbYQR0CjggYuduGg74ukBJUvl7qzvbohapQoEPPlhK/w8
         Btsu/qe+7Uy8yXazU/PMzRTk+IID6GHxo4NU1XuXxGEzvgjSCRVuawpEGqPuPovlhwKj
         JBTfKKOq+80HGD2GZqxLZMc+KLGtnU3h/W8nzRHGG/cTndObECJ1qMeqPltOC3RqZA0a
         fYow==
X-Forwarded-Encrypted: i=1; AL+hErGskh/gntqA0WJ744auQb5isYwCHuTSYRtsMlrykSsUNqSN8ckN3/ZeOHMAvLw3HM8iMUI7dGA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEej1UxmCR1B9HjKQjuUupYBluvrdu3YBYe4jm1/7FUP++ghYRX
	liat81iQxyaF8Up2k61MAhC5hTGRHAxfQWjTaP5/xdNMT30DAVj9X77rMCiVubuTj38v767BzlR
	Mc27ds/YczNBfTmI/DJey1GgU5fODkYbiTLoga5qMIoctu09C5a+Bm887A1A=
X-Gm-Gg: AZFdTZeMLZHTflJYg13iOEd0JnRV1sgNrtfNqbhPnrygBIwAUn7TGLStGrB29Kq2cDI
	fJ/mORHHE3LMclQoVICiRNiWKL9gYucwPBDce3WOk/siN6fRlkSzvMZCGIvCUNPPAduo7D+ik0Q
	Lw6XrBSuKASPl4q6zNekgwHAJNq8mx15mFaExSoqu/8tQvYEzw8XLmj9ydcsR9vxfcGsskCNrjh
	758jjdzCa7XvszoJ6p0e+y/byQT1ye7w5j+x9EInsY7flKAn2QozcmOuyUnNeO3l5eBpjY9pVBZ
	1XPGpOWjYz0TjiiHSwH8GFPcx1SgWV9SjwEJpEVlmswSx6w7ygNSdHMx+Kt8baxarDN660I22rX
	AGUjw2QtX5Y8bqoF7ObzX5o8+BLnEwYvXafwvtcQNX3LIAfjzmZXmlpbad1+G6Q==
X-Received: by 2002:a05:6102:2921:b0:7d2:c786:5a98 with SMTP id ada2fe7eead31-7daec750b0dmr5063340137.8.1796492362796;
        Sat, 05 Dec 2026 09:39:22 -0800 (PST)
X-Received: by 2002:a05:6102:2921:b0:7d2:c786:5a98 with SMTP id ada2fe7eead31-7daec750b0dmr5063309137.8.1796492362241;
        Sat, 05 Dec 2026 09:39:22 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfa05sm13045773f8f.35.2026.12.05.09.39.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:39:21 -0800 (PST)
Date: Sat, 5 Dec 2026 18:39:20 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: netdev-bot+sinfo@kernel.org
Cc: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Russell King <linux@armlinux.org.uk>,
        "Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>,
        Jacob Keller <jacob.e.keller@intel.com>, netdev@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH net] net: stmmac: keep RXC running for atomic filter
 updates
Message-ID: <axRMSAhP3s-hHPy1@lore-desk>
References: <20261205-stmmac-keep-rxc-running-v1-1-35f8cb71cb98@oss.qualcomm.com>
 <179649221052.3305.15602691154606585271@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="G7yaP/+MrZOkgDph"
Content-Disposition: inline
In-Reply-To: <179649221052.3305.15602691154606585271@kernel.org>
X-Proofpoint-ORIG-GUID: fPsRTv1UoC07-x2Y5cw5GcFNCHcvm-sK
X-Authority-Analysis: v=2.4 cv=Aup7T+9P c=1 sm=1 tr=0 ts=6b144c4b cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=jeKYxtEjmYGD5WCmXysA:9
 a=CjuIK1q_8ugA:10 a=B3okE6xkt7-XG4QQ1noA:9 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDA3MCBTYWx0ZWRfX4EVq1Cp4ka1A
 nwHeLzSFGRi0cZ601OgqPTwAsQNtay56Qyb2DOZV9MWg3hEo5Eu4CEim1nXzhmmYQ0WyBhmbK0K
 eMANjgR3+DMJ8l+KakB6ZUVscHssT6oI1JpePlG2bs9fBh7y2SEgZWng9+WMCK6ivpTUgLyMtz3
 wABmhydix5R/8J7a6QbQ8iQu9w76vEPYuurRN5qvb0SqWW4BykCKFoBLrfsIMgC/b/PtKLvnRLh
 6fonA2eCndKFePKS1OE9l4ZGwNtAvCxJnDf2SHEoSgQVWLyMcOPD5z6qSX2f7Zt9hBON584Al9n
 CPYMEYBtzkQwlpeyVaLDQu7OPxNPJsyj6QuGNP+UuIAl9YlCYzXx/stwdeQLl91H790eSfeKs30
 FGFJnUUCPJDi0rp9/5Fwi4BmO6kXLTy8SbQLeMy3+sdAPhb4VZlIegE+cd7fgPySNX01n7mc/ap
 e346ld6gBPXPZKdvnSA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDA3MCBTYWx0ZWRfX7KxpNpcRnqy8
 VJTYOcSuss5ILdA5Xq1McDbJE4KnREKH/7myo+e4fuWQTkKLXWVjJz6OPliDZiDWI6hCSVNKgmJ
 OEuE5ak9Kg8X4NgLWDBwBTAmzi8iwvs=
X-Proofpoint-GUID: fPsRTv1UoC07-x2Y5cw5GcFNCHcvm-sK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 spamscore=0 bulkscore=0 malwarescore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612050070

--G7yaP/+MrZOkgDph
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> Hi!
>=20
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>=20
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.

The issue has been reported by sashiko

>=20
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.

This is a real issue reported by sashiko

>=20
>  - What hardware the change was tested on. For driver fixes please
>    mention the device (and if relevant firmware version) used for
>    testing, or say that the change was not tested on real hardware.

I tested the fix on a Qualcomm rb3-gen2 board

Regards,
Lorenzo

>=20
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
>=20
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> --=20
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.

--G7yaP/+MrZOkgDph
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxRMSAAKCRA6cBh0uS2t
rAb7AQC7U2af6qbCJKUbOHQKun9fy2S1Gs1RLC03T1PAwi9fCQEAwva4q7g5Zcqb
m/+WYychK6O4SMl7o+9+001ctdwMrQM=
=52ZJ
-----END PGP SIGNATURE-----

--G7yaP/+MrZOkgDph--
