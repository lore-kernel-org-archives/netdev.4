Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.88.86
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797930916;
	b=GD92F3SL7ry6pl6n3wbDGqlpwPqFanTKwo6NKJa5UwyOb2nY4aqX4tizOyRLZZrQswAe
	 y/3M8BTu6LCXQWGGoc9gJDQEEpzosaAkkuIolsHTgX1lNRcD6qYVRSJpcR/quV8fuau4D
	 XJ3sJvVKBv3bdFQfG48nutM5Wzu+K0CZP7Ne9hCmOg69l75Hht5Q4l10C7dTJkW31kDyM
	 l2UO9tnnwxD7WVgOKSh/Mx6X+aV9K/X1mj0HxvQDqAr58v2UEk2sUmCRs2rKVYIhHLzxs
	 BQKXpiqqYCHcjDRUYl0vK5psnyCU54mRHth44cJuBnWgTY/h522oyzuTzLVWBW3DBlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797930916;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:Received:From:
	 Content-Type:Content-Transfer-Encoding:Mime-Version:Subject:
	 Message-Id:Date:Cc:To:X-Mailer:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Info-Out:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-JNJ;
	bh=br7EFhZ8t4a84fuazb4NRnKbqwXZvx3MeGJrykFC3Iw=;
	b=I9lmJxNly8p6nolOWKgQX6QRchONjtZhHCaTufvYIhunW0ewN/t3yNHzymZFAqDHjhU/
	 N5ffdVTIdTWx9eHSuFPQv+ipGPOcvXh8XhVttswSW0chhQMGPtIMIPeWrWvQbRZdQkkMo
	 S9lHiPNFvehEKgRLlN1JCaa1nK9BHzUDQepUC7GTkN0plp0wjuUwkwwnaaBV7Dj6WgYs2
	 tDpCLUYy108s0VjGnwKMmj0q2z4pTRbGi2otqx1ynnyUOmHiCxbuTGlg5b08YCd/EDayM
	 RZ5Lsa65TAkj/DlU8zjUFbJNjq/x691m8dE30i0vt5GxoDHkg5JSwgXVWINNSGE+W+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=icloud.com;
	spf=pass smtp.mailfrom=icloud.com;
	dkim=pass header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=liu9NFyj;
	arc=none smtp.remote-ip=57.103.88.86
Received: from outbound.ci.icloud.com (ci-2007i-snip4-3.eps.apple.com [57.103.88.86])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC15A606A333
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 09:15:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC15A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=icloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=icloud.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=liu9NFyj
Received: from outbound.ci.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-central-1k-60-percent-5 (Postfix) with ESMTPS id 65AC418002D4;
	Tue, 22 Dec 2026 09:15:12 +0000 (UTC)
X-ICL-RepId: 01a29d08-8a4b-724d-86ab-fefebedc0c9a
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai; t=1797930914; x=1829466914; bh=br7EFhZ8t4a84fuazb4NRnKbqwXZvx3MeGJrykFC3Iw=; h=From:Content-Type:Mime-Version:Subject:Message-Id:Date:To:x-icloud-hme; b=liu9NFyjBALVoSqM1J6EBB+12SF8+igJ6t5+1tK2QhwjCHCDapG0lBmY07jhADFKsbrAcXy2DtNI3VkCV5sM+85gr3o3L3m80tvyw6ic+qhRrFryp8WfXZH7SXV4l+Lt8tqhfohZQf9wfNgS71qH3Fapv/vDODdFEctBO1Y2NoxYBkNOhf98CCdwDcsd8BeekrZ3m4/nR0qkJUbS+VjSd6zjlixFWnxZvqJtPfwNpxkG/WJJ7HqOlYWogYcKRx6frRmcgs+4W5yjvcs38edEUcfn6Qxot6cAe2stknh7J0dbF64QSGeyuhtKDuX4k+IXRO4yy69Dh+yMNkikgSuNlw==
Received: from smtpclient.apple (unknown [17.57.156.36])
	by p00-icloudmta-asmtp-us-central-1k-60-percent-5 (Postfix) with ESMTPSA id E425D18002DE;
	Tue, 22 Dec 2026 09:15:09 +0000 (UTC)
From: mihalis.haatainen@icloud.com
Content-Type: text/plain;
	charset=us-ascii
Content-Transfer-Encoding: 7bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.400.22\))
Subject: Re: [PATCH mptcp-net v2] mptcp: diag: do not dump a released subflow
 context
Message-Id: <F803A853-AA00-4280-B141-4CB2AF27AF87@icloud.com>
Date: Tue, 22 Dec 2026 11:14:57 +0200
Cc: davem@davemloft.net,
 dcaratti@redhat.com,
 edumazet@kernel.org,
 geliang@kernel.org,
 horms@kernel.org,
 kuba@kernel.org,
 martineau@kernel.org,
 matttbe@kernel.org,
 mptcp@lists.linux.dev,
 netdev@vger.kernel.org,
 pabeni@redhat.com,
 willemb@google.com
To: matthewmckeever767@gmail.com
X-Mailer: Apple Mail (2.3901.400.22)
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxOCBTYWx0ZWRfX2kDi3nXLR/D2
 5/kP1MKrrKo80EGtHp+wz7y53qPPPLU6wNQw+5Xetc5NmnQzeDedMOBp7B3bdNJKcO0HDjSJosv
 pQzt3BHriwFePhlKsbUd87+uI5mEJ+iVa7VqtAMaIjO3211qQwwFBZVni/RuSAdSzUwGe2wvZDq
 y6lGaONFFB75eJ2BMQs8AsHteh9WD3oiC/aigVYnlVcubgZozZNCtG0A/FXh5YCtWiI28oV83fa
 q3tQ5uzZSk+YVtcrPSeOnaDr4jZA2HJ1o2KgXDSMNPzqZvkhq071jF9bI6i+yppF/iYm2sCra6q
 an2nfdpn/D2b5ZLlJ7FMzQMaerwjUHP/R3vq1dJzIO9YEker62U+whjM0ALZno=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxOCBTYWx0ZWRfX1K77mnSDO89j
 grj0Q9QdwInKH+KPzmOP/GSlZFrhfeW8bFAzSdPsh9YBCulfMmY4a4eunh+oXrz40P6QJOoooKj
 59qbewxmTnr03oj2bS3xzHmJlrLx4zE=
X-Authority-Info-Out: v=2.4 cv=F5vC5ahN c=1 sm=1 tr=0 ts=6b2a3fa1
 cx=c_apl:c_pps:t_out a=2G65uMN5HjSv0sBfM2Yj2w==:117
 a=2G65uMN5HjSv0sBfM2Yj2w==:17 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10
 a=x7bEGLp0ZPQA:10 a=DT-726ab62gA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=kibvr5HLtuNvmma_iept:22 a=umCF9qffkTw3Y9rqVfUS:22 a=VwQbUJbxAAAA:8
 a=wL7yzdG4H_wRwnvkyM0A:9 a=CjuIK1q_8ugA:10 a=ZXulRonScM0A:10
X-Proofpoint-ORIG-GUID: Is4QTdbl6_yWvG3x4JWF7QxmynWh8nOY
X-Proofpoint-GUID: Is4QTdbl6_yWvG3x4JWF7QxmynWh8nOY
X-JNJ: AAAAAAAB+MqkCKR316/r74zh1c4y03Llblglp6tl2rkwDIkDXKJP8hYnpTvmZn2Tvc4zte
 oCx40Iug3CUGTjkW2I6N6sv499VCDaGupX76zvWID6RvhusynJizsDKySs7NkvS75RqRd5
 +6MVSCEYLHXKN9JVQXhdakBENlAXIMxn3W5QhS4ScAqaLfzCfggNoIOZ9xV4ntLsDCw7hX
 JOsO8XJo0/PMWT2O4yjL8kPDDctYsQGdGO0TFOVEUxhxYmCHhIRBdC8x0MTV5hS6DrI6IY
 vGkqgte7IZXiiBReJbTRwyJffkWVcCE0RqHxwqfIbI1IZYOrP9badVBVfCagQcfXAkxhcg
 9VcAbMcO+KXj+zwk3s9Hm/do8ZtYOGRM2igs0tjLWKOjPeLfP/JnvB87F1lHMj0GFqlkUE
 CWkK3gxDaj7PPPGNnz5a1rF7a7Y2B2UPb3K3uVHSpUTPGuWzAPGIECNlgZBIcN04YIzBJt
 J5dfTrh+yNLr+U/FdJjph7VJdpJ9hB6Qn4hMNR3moxxS6einC6UTq1lGN6n3Yv1WalT3n4
 NnTTNVvCzqQ3BSSYh3mSTbCPCc+D0E3TiIaeJ5wWl/xS2phWBbF5saHRvM2RYGd0G4gEno
 wvuyeH3NqlAQw5/M8aG6wDFFLQVAWO5ry4RQGcmRj8bGYB5AN/z+17xTykI7G4u9wuVBh2
 +XgBtY5KKPvY9aTTG4to6SzoOcnRiByaFb44caPoAt5xyp9OskuzE6da3aFi/ELk1lARZL
 a8ioYpOMR8lRgtsnjUzADCl//hrrry7mPoGRwYa0dv7jnQzMITS4ehsTphfdhUNmF7cJI7
 C/8g5w7vAZQkQlCMGHF+olim3ExRuxk35cBOIdbv8PAK9AAqJPz3UYUEVwgw2X2czoD5h5
 ZZRqm2gjz3+u+PsXiAPm3WL/RjoW8wqJDukcQ4EraYn+agmwQlQGOEyvxLvb8pqZ4FF0/k
 k4l820R438okWyVb4AO1MxLqCC6VvbSRmkFVZw8SUu+l3ZMbpgMqCAu5iEYYaj7hTsCtsB
 MdAYgoBQMdeTBKZ3hbp0rat2I2qCfh3hCJEu3S9cpZC0eTIRfJ8g9JO2yQdyrQN1sZEXVb
 BoMXFX1bgf/cfsjUGwLjOaiHX/snEQ02fUZ/1S6+cATSYjX81wK3cSmFlM5XOtRTRGN90O
 kMS3gh5Q63BBZG2sgVXa+7Qb1UhC9TneZecOUlUxCWi1+jn/yawbCru6lcDggdmIDxCgUj
 p1iazN3otwALayRn+3MdnkAPhdodExVP1LfefJYj5kDqc7hBZL5k5YRw+m5hbOVJGPvkEb
 V4alMF1fSnj+sZmZEMHb3o1Rd26f1qKyKGJvsXVg+3LhrNQ12b+bhZTNzPIJ94d5ESgvWz
 M0gpSPrruKvYiTk=

Hi Matthew,

Thanks for the patch. I reported the same UAF in subflow_get_info()
privately to Matthieu, Mat and security@kernel.org on 4 Nov 2026.

I sent my own patch yesterday before noticing yours. Please ignore
mine. Yours was first on the list and v2 has the stricter check.

If you respin, or if the maintainers are fine adding it when applying,
could you include:

Reported-by: Mihalis Haatainen <mihalis.haatainen@bountyy.fi>

Thanks,
Mihalis
