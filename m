Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=18.194.254.142
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796269077;
	b=OW99PorAfhwV6PxGNV6pLWvq4TeFEJPbEPcZST7KHi6OKAyGPZ6w8/39ZNgpRc+PWRAF
	 GGnRL/BE3Z8qeXsAiTElWfPpQxieAMgJxbGnwU2QIM5hYuakh2wgyC/iofwJSEu3xZzpT
	 kcbR+1zfApumTOkm/UOQDyo2nmwDU9jLNTs0z6CI4wpOHLGaDx/cRWSiibqCVi/4uV5sE
	 ypGr+bKyG3NEMwJR+KQL7O/dc6q5rmTVu2QVnp+fldVz66yat+QS4JapgIyBLk4ZQMACE
	 dykF+S8e1OZ4IMZnsvoXdVz5fXUCpTbMT5NAbGecypl2i+t0Ldawb7mdARWyvveym4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796269077;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:Content-Type:Mime-Version:
	 Subject:From:In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:
	 References:To:X-Mailer:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=h4NALTQRcACGvhzIF0li5nodjDyvtptBmb+fxwuqtzM=;
	b=4uzGZVTDPwbicXufKYmesXnNjLFJtd6CHJoidCNwfw7xO+WFuD5nTtCsFpVDArxbqF2r
	 raqe9lzttY2e46PrDfYOBTvfZ0OEkMILiA1fl0KjQ5uNj9sKRjL2kOou8Hhk9fUQdQBM5
	 +lRZMn8uGDxa6ifn4pIwGs40Ybyfhbi8gLQjnrsSp/71Lms+L2/SmEUXk4vRFmlbKhnIS
	 IkeW5i0bQBtkDK5RKBaFgjpeBUBebX5qedMv51NDdWUvtUpVwWOpU+E2v7u/4dOK6BaRx
	 HI4amire++fWOh9w3Iqq7Izo56pb8cmXMjTTONXiKSYF1ji7AZp/Ku3WdYMJGa0EYXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=net-swift.com;
	spf=pass smtp.mailfrom=net-swift.com;
	arc=none smtp.remote-ip=18.194.254.142
Received: from smtpbgeu2.qq.com (smtpbgeu2.qq.com [18.194.254.142])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A6D8606A682
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 03:37:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A6D8606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=net-swift.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=net-swift.com
X-QQ-mid: esmtpsz17t1796269008t6d0e219b
X-QQ-Originating-IP: 89OgWcWZXk9HAo72cub2k5cICPMt/QIHnYnWR1MhGvY=
Received: from smtpclient.apple ( [122.235.196.55])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Thu, 03 Dec 2026 11:36:45 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 2290528345534444236
EX-QQ-RecipientCnt: 10
Content-Type: text/plain;
	charset=utf-8
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH net] net: libwx: determine the device role without
 pci_dev::is_virtfn
From: "mengyuanlou@net-swift.com" <mengyuanlou@net-swift.com>
In-Reply-To: <179620489491.3305.260604929573076953@kernel.org>
Date: Thu, 3 Dec 2026 11:36:34 +0800
Cc: netdev@vger.kernel.org,
 jiawenwu@trustnetic.com,
 duanqiangwen@net-swift.com,
 linglingzhang@net-swift.com,
 andrew+netdev@lunn.ch,
 davem@davemloft.net,
 edumazet@google.com,
 kuba@kernel.org,
 pabeni@redhat.com
Content-Transfer-Encoding: quoted-printable
Message-Id: <1D01B494-C9C4-4437-A047-C9C14BAAC386@net-swift.com>
References: <20261202094451.68743-1-mengyuanlou@net-swift.com>
 <179620489491.3305.260604929573076953@kernel.org>
To: netdev-bot+sinfo@kernel.org
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpsz:net-swift.com:qybglogicsvrgz:qybglogicsvrgz5b-1
X-QQ-XMAILINFO: N8JNkpf4c7ZReRRIRMo0WQ6WWu2djI74T5qn9nz2ZBjfhbgZUCung6Vw
	LTEnrmAiFW0IbfFluH/oD5+YnClhLzyrWGv5Q8Z0hB95gsz0eAOZa1frHXk8/GhZnvL7kp1
	Cjzm9mjmfjj++fwZwaKOBmV2HafJXn+tL3E0+elDrB8iCIf+/aTB57/AoZaEgzyzumFG8YO
	fpsINHfJQtgq6qA2aVNgDP5B9ufLZ8uazwVuP1F5nLLVpLdki8U2sMZjt/wT45q3rMk0454
	872ETux9VPoCriPc6CNrml3Cp04WiOpz/daeIE6Tkmoot7lanQSH8JSIiuIaoCS5Hn7GGhH
	Rj62d786tcs0K47YDmLLKD+P3oaNfGVeJRme3MJjeTHCf/EAL9tAZtmGJsQ5ejibA7GeXGZ
	TEBhNZKn3bvOFfgwVmSCtn5fJ+GfyoIpmX7erI21QjO7/CHlvj0cX+BfvEKZr95vNYBjxjj
	vv/0pVe23HsF2NsSPy2tmHYz9IpuKiyVrSJOX8Vc13cCgzZUWhzFIFBQjA/cNFRUiJ3s+Et
	bFheb7XcGJFR2HeU9u7o70IvMj7lcN7e58Eu/Gl8ICVOvnCVBNbUQdtVKpU2D3MtjKE+S+Q
	+5dDUm1bJbAHa7e8KcW1oxVUhzSABoRyTnlkwh6yDdOsqfUYl9DQDIudz1wcjQi0Nr8ZjGc
	/4uG1SdUOKtxOmxGgiR+o8pCK5TXSE81eW364tL0m8lCSycyRfo5Zx6RdpDBBf6N2HH6gi0
	LXD3cCDcUZBj9XTZEJK0DS8viDjwSFYBbaJ511yYGRJp6CiK8cT7awVFsdQhRueun6hYgfq
	capHTDfkFOwpoF4H4ZEmEGs2L6Krt2WkSgS68Gzh3PCUFYh8IfIpqPzreLFnZecE0UbFoUu
	VD3Vrk6PHNguTVvKmyJ9xFzIs+0UG21KGYN5aJlJRV2NTXLQj9BLKesqASWklszXlDUWpxm
	xpFKFYVHjM7cq4Nxks8hYbK8PNeNTwJ8b1g4dxflbHAoHnLW663po+/A7ZUt9iloqrNCCCI
	dtuPDoVqcDDaAfurgMGKzrEUHeEPSiaK03skvFRJhlltGPnDXb5ndZx0xz0+l2D6bjwyO/N
	Q==
X-QQ-XMRINFO: MSVp+SPm3vtSTYMEDQ9hPF91WYxRRDRt1Q==
X-QQ-RECHKSPAM: 0



> 2026=E5=B9=B412=E6=9C=882=E6=97=A5 17:48=EF=BC=8Cnetdev-bot+sinfo@kernel=
.org =E5=86=99=E9=81=93=EF=BC=9A
>=20
> Hi!
>=20
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>=20
> - Whether the issue was actually triggered, or is only theoretical
>   (e.g. found by LLM and not proven at runtime). If it was triggered
>   please include the symptoms, like the stack trace or kernel =
messages.
>=20
> - What hardware the change was tested on. For driver fixes please
>   mention the device (and if relevant firmware version) used for
>   testing, or say that the change was not tested on real hardware.

It was found by the Sashiko LLM review of the net-next
statistics series this fix was originally part of, by reading the code.
The evidence behind it is:

 - Commit 694de316f607 ("net: libwx: fix VF illegal register access")
   reports that reading WX_CFG_PORT_ST from a VF causes an illegal
   register access and hangs the system. That commit put the read behind
   pci_dev::is_virtfn, which is only set in pci_iov_scan_device(), so =
the
   read is still reached by a VF that a guest enumerated itself.

 - pci_dev::is_virtfn being clear in a guest is documented behaviour, =
not
   a PCI core bug (see the comment above genwqe_is_privileged() in
   drivers/misc/genwqe/card_base.h). ngbevf and txgbevf are separate
   modules with their own device IDs, so they know at probe time that
   they are VFs, while every role check in libwx used is_virtfn and took
   the PF branch in a guest. The five affected paths are listed in the
   commit message.

I just test the fix patch, for make C=3D1 W=3D1 and load in host os.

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


