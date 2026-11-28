Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795878428;
	b=I9IDwkivY/bXpTmcHQn2l+5LNNRcA9nEQRzQ0vXbG30C7A2TiW+YK0/Gt0ZVBBu21s0f
	 0L58SKycW9wmxt2LA4Pcx8Z+6np1hzvenItTd7tEvefFe9jCUIaFykg1KUVF+HJ6KlL5G
	 cbRhwBKPsSpRV2QeZdLxqAk8Q6hTyqkM4HpMqWRsB5Big37k+M4F8w/Na6yQzCZ4iK8+n
	 YTlNroBj+/kIdCUPzdcR+amml+JiSL/RjK+MsRDFu4HRjl5qNJYgi+lLS+kknunhfGCvX
	 s2docj7HCKk+YwNaMLItS0Xhwdl95/3Qsx2We4A2Aa05PADcEyr5FfXfi7CkbsQ++Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795878428;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=ClVtae2khtb19o1Dql7h8VoV1Wj0/r3koaDJkVoEQdU=;
	b=wnLgBqnL3mFvZIZpwRo5+A1aXkHmCnXumxXqZiHFRSBmnWom8NGmnU2hT1018PEviDgA
	 JyfJrgTuiyjchnkLKq6oJmbQaekck5k2ehNgwfUauFUJZtxFrgESlP0mVGdZNWhyrU5I+
	 3DY48nLbNnwzOnPohxSHVhMZueiwXLbOFQy5cYnCQ4wiPCiL++povRaOJvimBBFMrmKPA
	 UGW/w97m6I2x6pKfx919hFMf+H05n7Xh5if1WXJFh3NoFcgNkYdAtS00/c4WIukJu5wRi
	 Kh4mmZ3g8jm0uREPvIgoK+XhDX/wYk94nVHoHH1Oi1mpPwn6B7lvAbZWH1o6C8yAJEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=aDiuxX8W;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C45CD606A326
	for <netdev@vger.kernel.org>; Sat, 28 Nov 2026 15:07:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C45CD606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=aDiuxX8W
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c5188e4980fso585782066b.2
        for <netdev@vger.kernel.org>; Sat, 28 Nov 2026 07:07:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795878426; x=1796483226; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ClVtae2khtb19o1Dql7h8VoV1Wj0/r3koaDJkVoEQdU=;
        b=aDiuxX8W2+gteVCIUPG/FgvvNkM7Mmoj0rNnHSgJohxEqQJzvIbLfTx0PT3mHW/Y25
         TGN/ChZmozRhlPn+B7zhaDuFTbXHvKf42CD6eJwr6loO/mR7PdYlwhxM993dIbsHCZBq
         kdwmOqCAmLxRKMLOsaMEio51Dne5WhDXBU4hIKxLXALE0iajF2wAnqTIKZRppecVMIZA
         hk3hpnONDCMiDFfVrV5ikOyIAdz7LZ9HerEyq2PLh2/814ahKeRlAns1VJKX8cJVZtoJ
         pv1RtKe0VPbq46RR18/HFS16DxTZrxjXRXxKz9cqwX2Se56qKRqwk8Bj4kPX14r8cDt1
         LWOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795878426; x=1796483226;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ClVtae2khtb19o1Dql7h8VoV1Wj0/r3koaDJkVoEQdU=;
        b=CZDieAc34tnXvhNaWl8SHVJXWM2ALJ4F0Fd3r8z8W3/9bklaup4CydqqZHxHs5schg
         R2dHGSSOrng2C4vtCYT0jehxd85XlzYqeu+yWAEJmoTp9Ei3MmBqtkzwuJSoOM38J0RM
         G3Xv80AKrhA7FBL+ihyYDzIWyFKz1bK4zl9lcBYi0C9/OuloMCbjG32RykhJDZGHzFGn
         01i8gURbjC1XlCdCKLpLufE6B+JDXOy9TmZdWR6ktq6o8+FxGVby9hSyccAgdawZpCRT
         JTIEu4m7VzXzwXYn9Uz0UZs/kQtIzdPn7ihovETWeO0i3zTq+J2m3qrSV0FYx0esD5dd
         JTpw==
X-Gm-Message-State: APuU4Z+m56UoP5OSrVVkazNa3vWb+Thc1rYdrPhlLjaQkVBl0lRy8nbp
	KmMAjP+jJ+qEpl3O82EtH2xljd2r9ROtXNtTUKA9fBG2q3/nHqTNkKRfbgiiShicEw==
X-Gm-Gg: AZFdTZebhSHArEcVrQNDiIT9xHcl5a+sgQq1RUGA2tyx+bQkVbhSp8kGcY1Wmv7u+B4
	tWT0RlA6sFm/pV3fGY34b1vZdx3GN1DjOzy4NXRvT0C56egpj0eDcta4tTC1sqN6OQ2CdDaiTuW
	cyb5fRzh9lYKivMlBnxZ/W0CK5p7tYSXMg6VudeMCjzvZ6i/HT2KTR13/eExnyUvEZdnZcC7Fh5
	aCE7Xt8GjwS2IodkEMZ37qlZmv8XTjf58MyDGLUnVEAjL7SJ1wT+VRSQFwqkzW8INDwzCyVwpcC
	U0T24C4cqLFe54ySPCoW6Y2vO9/mINt9O2bKRcto7AF0xkcIjzuOiZe1cMaYanPs6nLrNeBbxx7
	tBAGZ1MXszKi0AliEvjbWAT10ybX7Z0UmHzwqBbTqElYkOdCuLuCkOFJ5uHDWaRdJTBg53EdsYT
	Qux0RHxxz+hWdxUjk8xc25AaePE0CChVwHNrgOlqLxN0MWT/VGVu1Ks7jPgfEubJvfWd46LDrTX
	xQqKlSv9y3mZM7oGJN5wdtzcnNuwjbXdxtXkgqR+/4rTj5bQZKyp7FxewNtjQcAcrLoWJ6GEDZZ
	4AHxrYfDM3/5hTbu/FH5SP5RF1igo472MHsIq9Ez/VAePQy+SVLVCm75cr7Fq3bBjdPwAzGsGL9
	ZHw0fNJs6JDseLhKyDldGTxV9V4OyA3N/+P8A2qFAIrWD/BopiPQz6uopgaj8pqL8r3uGbXvAjU
	IphYhZLRIjbk25BANYXFCaZWoivuAuyVtoy9ytZT6EAiFl4oGa2zw7wNfoNccnlQOp27wzAWce5
	6Q0nkvLfah88bUloVhx+kFxMDwgFclNfYVjVK1g2vfyNCyyV9Q8luIAfQ1P34FfDWFYic20nDLy
	9CKpeVoiFPMG6A==
X-Received: by 2002:a17:906:f8d2:b0:c50:bf14:8eb1 with SMTP id a640c23a62f3a-c513a84d84emr1751678766b.14.1795878426093;
        Sat, 28 Nov 2026 07:07:06 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.145.248])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8ce16sm965372266b.37.2026.11.28.07.07.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 07:07:05 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: pabeni@redhat.com
Cc: netdev@vger.kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	willemb@google.com,
	horms@kernel.org,
	andrew+netdev@lunn.ch,
	dsahern@kernel.org,
	idosch@nvidia.com,
	ncardwell@google.com,
	kuniyu@google.com,
	steffen.klassert@secunet.com,
	herbert@gondor.apana.org.au,
	richardbgobert@gmail.com,
	ecree.xilinx@gmail.com,
	andy.moreton@amd.com,
	alex.austin@amd.com,
	linux-net-drivers@amd.com,
	saeedm@nvidia.com,
	tariqt@nvidia.com,
	mbloch@nvidia.com,
	leon@kernel.org,
	linux-rdma@vger.kernel.org,
	alexei.starovoitov@gmail.com,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	john.fastabend@gmail.com,
	sdf@fomichev.me,
	izaiahsun@gmail.com,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	shuah@kernel.org,
	bpf@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v3 2/2] selftests: net: check TCP IP IDs across tunnels after GRO and GSO
Date: Sat, 28 Nov 2026 16:07:08 +0100
Message-ID: <20261128150708.2702219-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <e07adc3e-838a-4c46-a56c-eb47bb9e77f4@redhat.com>
References: <cover.1795284858.git.julius@bairaktaris.de> <2f75527eb49d7d4ffec32a61fd7dd080673dc57f.1795284858.git.julius@bairaktaris.de> <e07adc3e-838a-4c46-a56c-eb47bb9e77f4@redhat.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 11/26/26 10:51, Paolo Abeni wrote:
> This test is very unstable:
> https://netdev.bots.linux.dev/flakes.html?tn-needle=tcp-fixed

Every failing run reports missing segments; no ID check failed. The
receiver read a plain AF_PACKET socket with the default receive buffer,
and packet_rcv() dropped the frames that no longer fit when a burst
arrived while the receiver was not scheduled. v4 reads a PACKET_RX_RING
with room for all frames of a case and fails the case if the socket
drops a frame:
https://lore.kernel.org/netdev/cover.1795869698.git.julius@bairaktaris.de/

pw-bot: cr

Julius
