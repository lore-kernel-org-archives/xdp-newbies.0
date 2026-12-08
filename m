Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728699;
	b=qaa89W9UI7q96clPcuoCPiUu0s5n4S4j1b6NKtjM698pV8tmDgtnJjLYA94iSzE+kPW4
	 n9k2i9uiPk5WUckZ7YZShwXnU+M9WI4fqwDLG8mk0NFkYPGvShiPGygH5w3fuKyP8L56q
	 nAOy8zZB3B0C2fUNxGef7r+WCS1vJEmkm2JIwPASkLFxPm2h1auWIUKAaZT1LjT3A51zZ
	 XjnMIc2J/yqPhvoQNgJ3HJWbhsR0ri4gbCrF5xtdbT0dzZ/yOdf2mvpY0jxtCxC3bCBed
	 z3CWYiv5LCbnNTtXLmtT0DOH6io4jWcgqDsBkNoFKrnZU1CI6QsAvCfflpFYfKFq8qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728699;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Content-Type:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:References:From:Content-Language:Autocrypt:
	 In-Reply-To:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=0pmmFDwMSUwPUncm2x6M+tHFANvgfVUm0LQ04vhLttQ=;
	b=sadMiwcE0WB717bh/rtM8nLCqaULg77jegVzvF9lk411T94Hb5cpqE6wmnt0PdxrR7S6
	 WDaT3PVwvRi0by7rG15Zz9X2aH68kAfTglLyDNr3dGRW/ATowG1aDYSZdA19VhxvNQ2fJ
	 g2gaJSUMN0/Dpvixt2facZ3f1x9Fed2e+RaLg3CLqtv0A4dILghU8PxRbrpxhoKPETB34
	 HxshPWhQoQVY8wt//a+uAvzYoneSylG2zqxkk8FeeNfpVMfwVWA37i+BOlJ4KbO87jKBz
	 wZFcJIpLwu5BODuCeoYCGK02zAd2JfhtJ1trFDSN9qWGBgJ0CX+xF27fgDTLrup9qHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.com;
	spf=pass smtp.mailfrom=gmx.com;
	dkim=pass header.d=gmx.com header.i=pcolladosoto@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=dWWsjQac;
	arc=none smtp.remote-ip=212.227.15.15
Received: from mout.gmx.net (mout.gmx.net [212.227.15.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFB1D606A31D
	for <xdp-newbies@vger.kernel.org>; Tue,  8 Dec 2026 11:18:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFB1D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmx.com header.i=pcolladosoto@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=dWWsjQac
DKIM2-Signature:  i=1; m=1; t=1796728696;
 mf=PHBjb2xsYWRvc290b0BnbXguY29tPg==;
 rt=PHhkcC1uZXdiaWVzQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.com;
 s=s31663417:rsa-sha256:Dn9gxLx1JigGVzeuyUd77z3WSSWw
   /XmNRZd/Xmx9dhaqF0b3vZBI3ur1RnSg44O1Ku/CfQNXq1qycrnmvVhcXK4btiwqx5GTbdCiRxe
   UtOoKBJriigFMDvy56t9quqZ1jFg2KCXHoh+g9obr/ax97put2g5qXlH7fVCV91UJPGbP3eBdQF
   03dRpY1L5HBbAdnKGTLYSA1yu6jmQD/ug9GiEQj+HpXMLrfmgW5JlE5eyRxHuT622fjGkew7+sE
   vJKcpkRX513tEC9R5js7bT6Lvza5kWMXXvlluI5SVgk751+yySxtpurAlvnCI3Ra7Vb/p88Uzs6
   KGnaMdtE1pGjyg==;
Message-Instance:  m=1;
 h=sha256:
   DumKkFuGsi1JiARD+f4dWpD+1ElvlOFGQthN/dRXpAU=:
   eVcqo7MabH0LS6bH6Gn8tNi69uYYmYexAt0ewQOB8wA=,
  sha512:
   6Il4ydV/bi7IWKV1J9qC8PlGebiKIZsy85wIAZU/uVPDmGTSEq3WWcklHSVHAfMvp5egVWV//X9rPK9uCR8kvw==:
   AS8jPKHmVMDeJwakiAqbHw2iS4euR9InXMTOu1eaNfKS1X9D8jt1WwZwbcmA9uHyNxjke5VO5dwOihJc9f+aLA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.com;
	s=s31663417; t=1796728696; x=1797333496; i=pcolladosoto@gmx.com;
	bh=0pmmFDwMSUwPUncm2x6M+tHFANvgfVUm0LQ04vhLttQ=;
	h=X-UI-Sender-Class:Content-Type:Message-ID:Date:MIME-Version:
	 Subject:To:References:From:In-Reply-To:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=dWWsjQaco2+Jmk/TuxO0ZG9etOPz4/2YLSRKFIYkwWS+lmXgBbODWVBeCA/kzCVd
	 ACoKrLjpZrgEwbqy3b9yF/IlZLOnjmoO3CJ8N6B5FFEjWWFeq2IpGJrKIcv4sNzYS
	 950n+E+v8IKJMXU+aJk6aQZkG1FCphKnLKTkInRXZ+ljUJNFUFJeJ+qDZ182fLb+X
	 xczi3cOctEzIaQB8+p3FIVu0L42MjfgF8n/mMHa9+acQeT6SponI/sIcnYyl5D9J2
	 kuze+R/ogs/69khBdP/DvFVKDYufSzajyzlqO1ZhrTbzI6biVbjRWlV9tVmgOfnMN
	 yJb6kNYLsnfOYCeS3w==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.184]) with ESMTPSA (Nemesis) id 1N0X8o-1yLzeG0OUm-016RFg; Tue, 08
 Dec 2026 12:18:16 +0100
Content-Type: multipart/mixed; boundary="------------v6Iq62zujxokZrDsMe290zzK"
Message-ID: <93a2ca23-a76d-430f-aa13-71aa3a38a41a@gmx.com>
Date: Tue, 8 Dec 2026 12:18:15 +0100
X-Mailing-List: xdp-newbies@vger.kernel.org
List-Id: <xdp-newbies.vger.kernel.org>
List-Post: <mailto:xdp-newbies@vger.kernel.org>
List-Help: <mailto:xdp-newbies+help@vger.kernel.org>
List-Subscribe: <mailto:xdp-newbies+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:xdp-newbies+unsubscribe@vger.kernel.org>
List-Owner: <mailto:xdp-newbies+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: Digest of xdp-newbies@vger.kernel.org issue 63 (205)
To: allfoxwy@gmail.com, xdp-newbies@vger.kernel.org
References: <CAPH4NY2Ya8X3dLiaQwRp2XYntAjXnDPzjCvLMqK03DDg9BE-4Q@mail.gmail.com>
From: Pablo Collado Soto <pcolladosoto@gmx.com>
Content-Language: en-GB, es-ES
Autocrypt: addr=pcolladosoto@gmx.com; keydata=
 xjMEYNBjVRYJKwYBBAHaRw8BAQdAVNDK3ltXdpLE5sPmWQW7Jbjo7yHEtotnvXUoX4sqfpHN
 OFBhYmxvIENvbGxhZG8gU290byAoR01YIE1haWwgS2V5KSA8cGNvbGxhZG9zb3RvQGdteC5j
 b20+wpQEExYKADwWIQRfBX4S479kBtAztvVMirCe/8e4mwUCYNBjVQIbAwULCQgHAgMiAgEG
 FQoJCAsCBBYCAwECHgcCF4AACgkQTIqwnv/HuJt/WQD+KrkckcrRCR0R5uVD5oK1y+JE9nLb
 9Ops3c/Xvt4Q/LEA/2lHQ63vxnefrmiqOWnKwOq2Ilt0/usOwHvfWHMR6SMBzjgEYNBjVRIK
 KwYBBAGXVQEFAQEHQCQrueUdDChvsg6hqpdxmP7r6tntWKboZcBifFIS9cBNAwEIB8J4BBgW
 CgAgFiEEXwV+EuO/ZAbQM7b1TIqwnv/HuJsFAmDQY1UCGwwACgkQTIqwnv/HuJurCAD/Ymt9
 0EPPejXMv/r+W5hAudAvKD7Quqb/2uzNgbrc7jQBAPaqBU+c0+xpPw40xZWmFM39DfQPGpZ2
 YRcIkfNIL/sA
In-Reply-To: <CAPH4NY2Ya8X3dLiaQwRp2XYntAjXnDPzjCvLMqK03DDg9BE-4Q@mail.gmail.com>
X-Provags-ID: V03:K1:ISFtiB8xI2HuPALs235ZdCVJ/eZBCE6JgvisCeZuIyKG1gvUMET
 Ya9tI0/23ia2JvRqmwg9uZxyV/ChWsiCPAyO8N6fA6BE1mhQOwoY9ebOj8dPBi8fH4LLSCr
 Q7wwXFa1XYf20SQ3AY8POYP1u1IYKB9WeDp89Kmc+u+pJJgQLIACaz26B8oyG+SQzEOH291
 HWga4m9jwRMCitxgKhw8w==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:ig2iYRzJ8dI=;ORehm0XpNm2uZOsNmeiad3rWaTL
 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
 pzjWqmrfxW8IrvcDVR9wOJA4f6opdgOvFgBgw==

This is a multi-part message in MIME format.
--------------v6Iq62zujxokZrDsMe290zzK
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable

Hi Allfox Wy,

> Thank you for this detailed explanation!

Thanks for the kind words!

> I need some time to read and learn. But now I feel I got a direction to =
dig.

Yeah... this topic can be deep, but every bit of time invested is worth it=
!

Actually, after proposing the solution of embedding assembly (ASM) into th=
e
source code to circumvent optimisations I decided to try and do it myself.=
 I've
never had a situation where this was necessary and I felt this was a great
opportunity to learn and share the outcome.

Long story short, you can embed assembly directly into the C source with i=
nline
asm statements [0]. Clang is compatible [1] GCC syntax for Extended Asm [2=
], so
it's just a matter of deciding what to write. Examples of using inline ass=
embly
with eBPF exist both on the Cilimum docs [3] on a (great) blog post by Que=
ntin
Monnet [4].

So... for our particular use case we 'simply' need to implement

	if (tot_len < sizeof(*iphdr))
         	return XDP_PASS;

Taking into account `sizeof(*iphdr) =3D=3D 20` (i.e. it's a compile time c=
onstant)
we can encode all this into

	asm volatile goto ("if %0 < " IP_HDR_SZ " goto %l1" : : "r" (tot_len) : :=
 ret);

Parsing this can be a bit tough, but everything's on [2]. The gist is:

	1. volatile: Prevent the optimizer from removing this instruction.

	2. goto: The instruction may perform a jump to one of the listed labels (=
ret in our case).

	3. This instruction produces **no output**, hence the first empty `: :`.

	4. This instruction permits register (r) operands [5] and will be passed =
the value of
	   `tot_len` through that register. This value is substituted in %0.

	5. This instruction doesn't need any clobbers as nothing will be changed,=
 hence the second
	   empty `: :`.

	6. This instruction can jump to label `ret` (defined in the C source). Th=
is label will
	   be substituted in %l1.

	7. IP_HDR_SIZE is set to "20" as per our macro.

So, taking all this into account the produced instruction will be:

	if r3 < 0x14 goto +0x9

Why? Well, because `tot_len` is stored on R3 before, 0x14 =3D=3D 20 and `0=
x9` is the offset to
the provided label from this instruction. This all actually compiles down =
to 2 instructions

	;     asm volatile goto ("if %0 < " IP_HDR_SZ " goto %l1" : : "r" (tot_le=
n) : : ret);
	12:       bc 33 00 00 00 00 00 00 w3 =3D w3
	13:       a5 03 09 00 14 00 00 00 if r3 < 0x14 goto +0x9 <LBB0_7>

as seen on llvm-objdump -S inline-asm.bpf.o. The resulting program can be =
loaded with
no problem at all with

	$ bpftool prog load -d inline-asm.bpf.o /sys/fs/bpf/inline-asm

and the verifier shows

	; __u32 tot_len =3D bpf_ntohs(iph->tot_len); @ inline-asm.bpf.c:31
	9: (69) r3 =3D *(u16 *)(r1 +2)          ; R1=3Dpkt(off=3D14,r=3D34) R3=3D=
scalar(smin=3Dsmin32=3D0,smax=3Dumax=3Dsmax32=3Dumax32=3D0xffff,var_off=3D=
(0x0; 0xffff))
	10: (dc) r3 =3D be16 r3                 ; R3=3Dscalar(smin=3Dsmin32=3D0,s=
max=3Dumax=3Dsmax32=3Dumax32=3D0xffff,var_off=3D(0x0; 0xffff))

	; if (tot_len > 1500) @ inline-asm.bpf.c:32
	11: (26) if w3 > 0x5dc goto pc+11     ; R3=3Dscalar(smin=3Dsmin32=3D0,sma=
x=3Dumax=3Dsmax32=3Dumax32=3D1500,var_off=3D(0x0; 0x7ff))

	; asm volatile goto ("if %0 < " IP_HDR_SZ " goto %l1" : : "r" (tot_len) :=
 : ret); @ inline-asm.bpf.c:36
	12: (bc) w3 =3D w3                      ; R3=3Dscalar(id=3D1,smin=3Dsmin3=
2=3D0,smax=3Dumax=3Dsmax32=3Dumax32=3D1500,var_off=3D(0x0; 0x7ff))
	13: (a5) if r3 < 0x14 goto pc+9       ; R3=3Dscalar(id=3D1,smin=3Dumin=3D=
smin32=3Dumin32=3D20,smax=3Dumax=3Dsmax32=3Dumax32=3D1500,var_off=3D(0x0; =
0x7ff))

Note how, unlike before, R3 is constrained to the [20, 1500] range instead=
 of the [0, 1500] range
thanks to our second change! This program is now **fully** compliant with =
(what I suppose) was
your initial intent of checking

	__u32 tot_len =3D bpf_ntohs(iph->tot_len);
	if (tot_len < sizeof(*iph) || tot_len > 1500)
         	return XDP_PASS;

It simply took quite some detour to implement all the needed checks :P

Anyway, I'm attaching the source for this new alternative. The Makefile wi=
ll also
produce the backing eBPF assembly (i.e. `clang -S ...) so you can take a l=
ook at
the intermediate program representation.

This will hopefully be useful to you; it definitely was to me!

All the best!

References:
0: https://gcc.gnu.org/onlinedocs/gcc/Using-Assembly-Language-with-C.html
1: https://clang.llvm.org/compatibility.html#inline-asm
2: https://gcc.gnu.org/onlinedocs/gcc/Extended-Asm.html
3: https://docs.cilium.io/en/latest/reference-guides/bpf/toolchain/#llvm
4: https://qmonnet.github.io/whirl-offload/2020/04/12/llvm-ebpf-asm/
5: https://gcc.gnu.org/onlinedocs/gcc/Simple-Constraints.html
=2D-=20
Pablo Collado Soto
+ ------------------------------------------------------------------- +
| You have no chance to survive make your time.                       |
|     -- Cut scene from the game "Zero Wing"                          |
|     -- https://en.wikipedia.org/wiki/All_your_base_are_belong_to_us |
+ ------------------------------------------------------------------- +

--------------v6Iq62zujxokZrDsMe290zzK
Content-Type: application/x-gzip; name="verifier-fun.tar.gz"
Content-Disposition: attachment; filename="verifier-fun.tar.gz"
Content-Transfer-Encoding: base64

H4sIAAAAAAAAA+0Ya2/bNtBfq19xUxPUymo9/ErhNF6ztWgDrK1RD9gbhixRFmeZ1ETKsbfu
v+9ISYnSdElWpFm66vKgxHuQ9+DdUWuS0YiSrBPlzGl9HHAR9gcDNXr7A7c+VtDyBj13sD/s
9fvDluu5fa/fgsFH2s85yIX0M4DbWOouwrruf57RBWV+Ys/TyA5ubA3l4GG//0/+9/a9wv/9
wXDY7e2j/3ted78F7o3t4BL4zP1/n7IgyUMC5nqVUJZv7Ng0jNPZxxgJDv7NYpKkJBN2PH4P
krCQ+kzhjPshiSgj8Oy7F7PJ7HgC7sZ95Lrg7MExkyRjRMIk45IHPIHUD5b4vucYxvTZN21z
E6amZVAmAZ9maYZPs8QXckbT2XwrSVvILA8K7CqEvUBuLPjTAIQ1pzgR+tJXu4FDaBczVns2
y4d9C0k74wp98A7LJeQHhqYtFyYyjsMM9nBEngKv0DSC9qkEhfwSPAvGUC1oaSoFGZF5xuCH
p5PZ5Gg6LcUrfmTrjGPUGo0DXxyCtrrkTLQrW1pXiSl3SVO9SRzqilXbes+OFeW/3DGaqdcF
ydFBhEGxWyZ5LJSwzrhE1BarSB+DoH8QHrXV/ix4+/ZUyBi8geteY+FHsKejQoWE0rCYsgot
Kmkd8C5qesY2Pry2qko1HYvLtqkEAEa1kjHC2N51uxto7+bWL8x8WNtW/dkq5VyQ/pehY32G
OVhQzkCfgfLFtFAz1CCIMTvNEhoQJsjPvxY05aumMZ9PvjUPjA89/+fy/0t/iac3ITeZYFrn
8r+u9e+M7mAwrOq/O+x6Kv8Pe+4t5/+Mc3kZ3VX4TxQmb14/n8LoEKraDxHdkBAow2pAOr5Y
GYafJCPYafthKPII0aD7A/4Q5zS7ZV3EihrWMHYLjhEUDwGcFhvjXpD4bAEd/H3dhQ46Y4El
AamgE8DOY+hw2HlSSRCXSXiXfVpjP6UeGfcQKTlWn7mMIMxXKaiQB0dshbNUBSpxEOOUHBDx
bOVLCDA9nS1p2JMXr1/9OIIgIT4z9H+U/CRbQSeCvULbchQ1vv/a2xfh3Pk/c/qNdoBXnP+e
OvPV+e+pe4I3wAzQnP/bgLvS/zkOfE8g4HkSgsy2WMZVN0PZgkb4EisUQ09huYyJH5JMdxHg
CyCbNPFxxVCJwCIaS5mKkeMsgsBesNzm2cLhOq5DHgg13enbj+yBE6SpMy2XoIEvsejasVwl
D5WgeS71qmlGsCELiBA8gyUNlgIzI8wJZgUCJ7grn2FdFzxZk6qvsWzbhuNISZExFUiVEfag
EBf4QrE9CIERTLKoJFn7Se5jQ6LQKz/IOMgTLO/gYxd7QpQUEWurUNQfVYfK+hu0T/t4Mnvx
9M1s+pOl9qVkFGcYLSPIap5sbSWhcopmERYUQx1TIu6L+uSp8Eq1en9paZ8didIKjEs0RLJV
LngftdI6SRC1SpEIm5ow4KHWWquIHAdA5QMBhSAsOVtYcHSOMhI2QWxBEHUCaFAqv4LRBF7x
0mq/5/gkCntjpkZWpEMHlQGkIgfdS5h2MXZuFx07J8hiGxf1Nruu2dxNPpu7yfVuIBhoX+OJ
yTED6NgkwfIaWcd5tsEYDEnYOcLyqhKNitFKIGVFn6EiVB9kjHOxZdLf2JoESzLGRIIE2Kos
lBfaJu5818X7lFkP2AK5m3gmjPDHzMxT9Sw9gzpZn/xVqso8KqXMCfyGXVyZKrTlVKpU0aas
GWV8VU+MR9OXJWOVgjGq1zQklWAfEh8Twll2j7DaSG4bqNLo7l7kPhDO9X+69b/hj3+tq7//
Dcv7X3/Q7w67OO91+9gSNt//bgHuSv/X1NimxjZf+e5YcWiggQYaaKCBBhpooIEG/lfwNy4F
nK0AKAAA

--------------v6Iq62zujxokZrDsMe290zzK--
