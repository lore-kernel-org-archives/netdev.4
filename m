Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796703311;
	b=gkW3CNsmOMi0sv5XFPBZu5kSMgW33z2iCV36FZ9vdl7F2Wdoc08h//lSjAQte/d+jm3B
	 8OpWOh/0SEagUVnlx/PYRp8t9jCo1GD0coc0fUspTuuvGBmF5/CH0Atr1Q0JSJAxHMjkb
	 2Qdr2jKT7nmyzlO6J0aK+GfkQ2/4Z/Nz/3zc9dRZ3VnLeoMOo0oZoiOnWYmij5FTX/4x+
	 +TN560JZmi1YCWt5x8WN6Z8ZKDungD9JVSj/vjPfU/haphLKBhBU2zkbTYFg9VI3LsEL3
	 WvHW6bCqizgltq/BC1IlENQYsKkDjH0yQ4DJ+3EmBxP+09WQrinG6HxOZrShYtlLfeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796703311;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:Date:
	 Message-Id:From:To:Cc:Subject:In-Reply-To:References:
	 Content-Transfer-Encoding:MIME-Version;
	bh=0BiOTbzggNvcKO5HyhBWCygAnn2hnSHJsKQdqOMFYmU=;
	b=4q0wy70u0+1tHCFkbyFQAzCt+xJ8dUkkRFLMTlzLrONTXfA9JG5IzXLVd7+FWPGxqSYm
	 wneqrFVZEAAKCsyGTUncKLkB0yA39MpO73QQh1sbLdFzy39y04nfwzY5yCRr+86TXGXqo
	 IZDCi15U0ibfn8+wJkVJXOGTYxrS+pVKH6Qo+WAf/1UzgLi1sBM1vqDFgoo18/YVDOnBV
	 IbghgNB33jf+lmT64yGD8pF5vn9H1fvRIJ1cIWCnsjq5p7yCldeHuJeSg34jiZgOOsfid
	 So2BgheNVYPFXd0TAdWL5DBFrU/eGNCb9UdR7kAbgO0A7hN0kSpiPH6cGO/PNhR9qOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yq9OCqYo;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23A48606A330
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 04:15:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23A48606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yq9OCqYo
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8b6b22be970so1646809b3a.1
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 20:15:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796703310; x=1797308110; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to
         :subject:cc:to:from:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0BiOTbzggNvcKO5HyhBWCygAnn2hnSHJsKQdqOMFYmU=;
        b=Yq9OCqYoUnrF8hkU96PaV+kvj8bQer6x302ZM8yCQCbo4pw45juM5Pcs6zawaZmwJ+
         8sXSlYMKcS4ZJH1hyUCx1V4ES/KDI16J4UimRqA4myVnuEuRzt9CQJ6KQtIbKY61z8Mr
         sjCeozHjeomt8PLPzVCRNUM0mYd0z/vgLkQIY1BZ7mUAgCmwR7WbrkOH8HLZZBTHoiuO
         kqcXqgI7TDa2UYWb/uZeijAQDRYjhaXyJbQDWdwDIWLCQRS6oFOEhrmZ7DeEs2daj0PM
         7EP4/5DtRt/z2vSWLUXT7I7GrZxVbwR3GLc62Bckz0c3mWSdcP4Lwgy5TpHmGRMPTQEM
         KwBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796703310; x=1797308110;
        h=mime-version:content-transfer-encoding:references:in-reply-to
         :subject:cc:to:from:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0BiOTbzggNvcKO5HyhBWCygAnn2hnSHJsKQdqOMFYmU=;
        b=uDgnvwEopASHg0ohSbUmG6iaBPPYqte2m4dhCDq/CH6P7Rh0eP83HNSlFVotbSJNO0
         5yJf6DP3JhSfsA4JyD4+Zq2DjlWHPZnfazSCw7zunHp8HlucXE5uWwK83C+ey+/UUAqK
         1/+ew2rdXp0smWy8B9lxeQBEGHe9wWWns6B6HtDpYMYURSi7N5bZZaB40capBWpixm9F
         XCdaq3U7NSdkuyClp6Y6TsFDUWti3LBzletsn9TNmSW+o4Y/zcL8Jv0xvKGuQQ6RVHns
         9RtioeU0n37InoxCexsvwaW/cVwsItYXypojwAe3sLt0rf59U75dHwaMz02BRnoAaro0
         sPmA==
X-Gm-Message-State: APuU4Z9hGb3nXr/yDTiLG7Ds1gOuFpid8t195L9/Ah5yT8O/DMTNN9Gw
	xY5w5PqJKw2FuCcJazK2SPAZfChvgjwGtCUqWi445p+zsmPcsi8Qi52R
X-Gm-Gg: AZFdTZdcEX1lkZMIv698hvrzC0yHIZM0IdDyJzAHMEW5reoRSp6ibAzcVs25K8ZJ3Se
	dvsboU8ekuU87Rycpr8EQ1so9f4+//zlRd96FVY+vPvCu1a1egxCU1swHFPSz5e2SHktQjYjEwV
	EuZlqcA1SzhjUhVOWw45ZZJVfq2DeOtBf/NNfmermr3i7gNwSWigUJ4Ci5oIAGxChKMV7jdtsji
	K/Al6IMKRlT3zlE09HT0IZEOo64cCoMbwGl2tNrSllzdyOwn1H7cWQfQdHTwgRsC/HiDE+yJ/nZ
	aa6xISlWtW717x+IH/WUAspEAttAcVtiq1Hutsta8uCpU8XYQOMiF2AdkKYWvDO0oTAWO4gothL
	Xqin0jk4VH446oP54vVQOwHmTlCDMxpVqYz8pO3SMDsXLEbfcCaFQeoG3Ja6lo1uaRT/fIYkAqD
	uzWsLQvRkMJkBRhC5ElA1x3wbv4K7cI2+HH/QITnlA9KbXGs3ljnkKF0uRPdGBRBiK2iIGgB2Jj
	NcMvE0Rs8LovuVyWVCJBWOpAaDwl4X9mRT/MwZRVduelBHQ4Yy85GHRw3hWYJ/WusXnk0NU97Bn
	4pJFMpAGowdY0KgQyxGbx82TSjo7Cinmj3kxTfECcD00RcUsqHKTi9lEIIpThjN5AZdX8BU0GLg
	NxE+jXgXhqerRVPiQlEnojZeuRDj0ZE9Iag==
X-Received: by 2002:a05:6a00:448a:b0:89e:261c:448b with SMTP id d2e1a72fcca58-8de2dd0050emr12015384b3a.34.1796703310174;
        Mon, 07 Dec 2026 20:15:10 -0800 (PST)
Received: from localhost ([153.61.198.252])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e0858fdea9sm3698789b3a.36.2026.12.07.20.15.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 20:15:09 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 04:15:09 +0000
Message-Id: <DNF261KV95UT.1JQRX4DOQOFAX@gmail.com>
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Paul Moses" <p@1g4.org>, <bpf@vger.kernel.org>
Cc: <netdev@vger.kernel.org>, <daniel@iogearbox.net>, <andrii@kernel.org>,
 <eddyz87@gmail.com>, <memxor@gmail.com>, <edumazet@kernel.org>,
 <ncardwell@google.com>
Subject: Re: [PATCH bpf 3/3] bpf: Validate TCP option lengths in
 bpf_tcp_ops_store_hdr_opt()
In-Reply-To: <20261208035253.665405-4-p@1g4.org>
References: <20261208035253.665405-1-p@1g4.org> <20261208035253.665405-4-p@1g4.org>
Content-Transfer-Encoding: 8bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Mon, Dec 07, 2026 at 07:53 PM Paul Moses <p@1g4.org> wrote:
> +static int bpf_tcp_ops_append_off(const u8 *hdr, u32 off, u32 end)
> +{
> +	if (off > end)
> +		return -EFAULT;

Patches 1 and 2 are not necessary. Don't trust your LLM so blindly.

instead of all 3:

diff --git a/net/ipv4/bpf_tcp_ops.c b/net/ipv4/bpf_tcp_ops.c
index 432ca07..78f7171 100644
--- a/net/ipv4/bpf_tcp_ops.c
+++ b/net/ipv4/bpf_tcp_ops.c
@@ -120,7 +120,8 @@ BPF_CALL_4(bpf_tcp_ops_store_hdr_opt, void *, ctx, const void *, from,
 	op = skb->data + opt_off;
 	opend = skb->data + tcp_hdrlen(skb);
 	while (op < opend && *op != TCPOPT_NOP) {
-		if (*op == TCPOPT_EOL || op + 1 >= opend || op[1] < 2)
+		if (*op == TCPOPT_EOL || op + 1 >= opend || op[1] < 2 ||
+		    op[1] > opend - op)
 			break;
 		op += op[1];
 	}

pw-bot: cr
