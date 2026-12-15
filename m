Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797365165;
	b=Ts8hjgpmhcOkrGJGFOFrxvZWSpsnD9U7orBsbE3WJqDwMQNJL8SIlX8dPIgZgEOq5RI/
	 1qcP1f2asMNS9PQKaHyVuhdu6zL3tYtXAocG2RTTP05RF5hmF3L9xY219mZKLEp0rdcbt
	 J1rZiKEX0SKVNuRXnDAdlr59ZH2z0Yols6fkbc+YpSsrEGLwmbz1snRYpQ1ESwqaqIiY1
	 vovIDwglaGKzjlpgf0XzpT6YUkJGWtee43mL3T8+6OIKj5ORGEOvwG5Qk/o94/J7xcEWi
	 EXhyagHDJcWNKIF0DDZ/loaLB1tBQP5E7HesDkULSyiui9X+AgpeEjNXbnj2t5ZmUxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797365165;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Y/saVvckbMUDzaGkvoNBqtG/2PBum3ovzeAnIWw0hg0=;
	b=o6VRWAVIAPMIxxITA3FOGb3almV0Qt82NX0uinvDjmBFVPHFhAzf4ICRK/3dpXFEjfxH
	 d/LoLEKyd/RnqaVMaEZiEVFMsQSaPhNUTMsJXLzEEMmiiGfY2NH69kaKH6r8iD1YZrHla
	 RKu4AurKivCWkxSuvFjeb2GC27wHeX16weL3TNtEMdJyGB1kyvs5px7KCqzHc0QzulcMB
	 soShpMPXfKruaxbJUr3nEdVpj+0JXp3lCxKizy7SUOjDqFtjuWymygyoqJkVcYk4C+vbk
	 ApWoqUMENc3wixqnV9T1VoZioQNmveFMdUZ55JwFPWdCdnuxK75LQnjqBhlgYJZzY5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pIPJYY0e;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92740606A321
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 20:06:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92740606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pIPJYY0e
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5d5df1f13so1034386c88.0
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 12:06:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797365165; x=1797969965; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y/saVvckbMUDzaGkvoNBqtG/2PBum3ovzeAnIWw0hg0=;
        b=pIPJYY0eMD5dYruQOdJ8SnqqhBX7a6a04IVS842eeym/OG/SMGhzkGhJyh9yr/bfPD
         ti2JJHefk94i3rRhZ4/0XnERWBz1KpB2Em449Y2KdSnlyBQhQ2Izr0aKvwJXzXMCa4CI
         7SPdjVk63P5fMZOrX82tAwrWwb8z3W03+jlAoeddcY/82V0z0H72Rva+8Zwu/QlRgA+S
         tHqUH0VnOd2NxSyXQ/9+F6+v8AZsZJ+vq3m1cZnfkZ2HjaYD3K2xYHP8vc4JfVq2FW2Q
         B3MD/1KA8J6JmCbW3jEhSilUAh/gl4P5/9usCkX/cZ5wTj6VDgkJbkEtMfv+N0sTO884
         7/cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797365165; x=1797969965;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Y/saVvckbMUDzaGkvoNBqtG/2PBum3ovzeAnIWw0hg0=;
        b=LYgGvFa2d4OVvx7bpuZZY3WhKHXshsWC0HRzh/xvFvvrCi56yg3cj70AAqDS3DhLtL
         R/zfIrfkxIvFhIflR6PH8/bj9IgN6LsCEDWxikRk61914stV8RarfrlOxpt0EzVTrp0T
         M0iSpLbXZS8LveTWLoqSrOQqTtgDTl05zIwiFGQ7oH32dagdPS+frLe4M0G/tE+6+HyR
         H5i7bwraQ+u0V8eVjeGeq2PLKkc36CqXm/ildNGLwYo1eRB4tcUXxI7Y8xp5g5C2EZlY
         pN+t6PNHhfaZ/FRETDx0tq46FqVSNe7Frb/yimJxNOiX558Z2byvqneK5hif4/5c/ozy
         03Ig==
X-Gm-Message-State: AB4q+uGj46yrQv9hEMA+oISHLwHuRgskYHUGgeJT5I2Gm65x9IIuHCDR
	kgd5ianPtHihOLhoaptjM6Fnfa7FWC0qwSs3xUxB0fIwu+0HVpz23Af3t4ev/w==
X-Gm-Gg: AZFdTZdxZxqdXt7fE/gfZkabebSXKg+0RgaA2m3qXbJsbVBECIfUeFcbKMlLC41nnUR
	vIrItk9vkaYUX5ri5btDoYc+B1EGtRzT2rzw8hEXA4h98lxhtu++Q0SZA/AVvA76UyRiMPtO8pV
	7gihmVXXOCrFqVTPArGRvnsq0lvZz9Y+Ap34pRR1Xy7g7wsnaeYfhahxmJm1Cu3grf/EJrkEvF0
	A68U05REpbbMyxWIZMigndHHnX3WWUWV3CCd+55d94C9ArrkfO+U+RQiFUCDlFYwe/acytVRJAz
	YVyBfr3ylpTKnTWst8HDPJ4tZ+cR8sye3+ohqHTzTqW/45zTwKkOhsfGE44QKlLCBV3tWlzxtAh
	4TTAglLEcEYbqDzRoXQq/a6BXdT2+jJ19YzFDR7m4zP/aPM4nQ2r01h/a9RGjMofRQJd1reb98B
	huk65wSNy45aXL03iqEudsYG3KVk7HX3vTsmrF2pGvXXpNAmD1M86WM6/n7NV67NFZaydA3IJGG
	UjyFzVn2ZBpb7v3WbotH35NLaYBNX0YQ8afonzL6lPzuzhl4tdma0b4UMjh130GYSiMFQbFMK6L
	Cn9s92a83626r7IRvauiKmy0aIXlXcbS/KS0OtPs+vOEKkcV2UhCXtwg49rmOEQrTC02TpQlnoD
	bktsKCEuz5DLf0IGZ9ipxFNktuhCGxCyY5PNfCEwr9AeANA==
X-Received: by 2002:a05:7300:1913:b0:386:9ba8:2864 with SMTP id 5a478bee46e88-38a53bcb67cmr677122eec.0.1797365164543;
        Tue, 15 Dec 2026 12:06:04 -0800 (PST)
Received: from l ([2603:8002:ea00:6800:2222:bbe6:49b5:495e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a51211590sm1643921eec.19.2026.12.15.12.06.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:06:03 -0800 (PST)
From: Dave Seddon <dave.seddon.ca@gmail.com>
To: netdev@vger.kernel.org
Cc: David Ahern <dsahern@kernel.org>,
	Stephen Hemminger <stephen@networkplumber.org>,
	Jamal Hadi Salim <jhs@mojatatu.com>
Subject: [PATCH iproute2 6/9] tc: tbf: compute the burst time from the 64-bit rate
Date: Tue, 15 Dec 2026 12:05:55 -0800
Message-ID: <20261215200559.1930298-7-dave.seddon.ca@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261215200559.1930298-1-dave.seddon.ca@gmail.com>
References: <20261215200559.1930298-1-dave.seddon.ca@gmail.com>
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

At a rate of 2^32 bytes per second (34.4 Gbit) or more, a burst of
4 GiB or more is installed too large, by the rate divided by 2^32:

  # tc qdisc add dev lo root tbf rate 40gbit burst 4gb limit 10k
  # tc qdisc show dev lo

shows "burst 5000000320b".

The burst time is computed from opt.rate.rate, which is capped at ~0U
for these rates. The kernel recomputes the time from TCA_TBF_BURST, but
that attribute is not sent for a burst of 4 GiB or more. Pass rate64 to
tc_calc_xmittime(), as htb does.

Signed-off-by: Dave Seddon <dave.seddon.ca@gmail.com>
---
Before, a burst of 4gb is shown as 5000000320b at 40 Gbit and as 8Gb at
2^33 bytes per second. Now each is shown as 4Gb. A burst below 4 GiB at
any rate, and any burst at a rate below 2^32 bytes per second, are sent
as before.

 tc/q_tbf.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tc/q_tbf.c b/tc/q_tbf.c
index cbe11025..728e6189 100644
--- a/tc/q_tbf.c
+++ b/tc/q_tbf.c
@@ -217,7 +217,7 @@ static int tbf_parse_opt(const struct qdisc_util *qu, int argc, char **argv,
 		fprintf(stderr, "tbf: failed to calculate rate table.\n");
 		return -1;
 	}
-	opt.buffer = tc_calc_xmittime(opt.rate.rate, buffer64);
+	opt.buffer = tc_calc_xmittime(rate64, buffer64);
 	if (opt.buffer == UINT_MAX) {
 		fprintf(stderr, "tbf: burst out of range\n");
 		return -1;
-- 
2.56.0

